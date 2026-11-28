//! After a finished migration, frees the 0.1.x files that v2 holds as a
//! separate copy. Files v2 shares with 0.1.x through a hard link cost no extra
//! space, so they stay and 0.1.x keeps working for those documents.
use super::*;

const RECLAIMED: &str = "migration:v1:legacy-reclaimed";

#[derive(Debug, Default, Clone, PartialEq, Eq)]
pub struct ReclaimReport {
    /// 0.1.x copies removed, and their total size.
    pub removed_files: u64,
    pub removed_bytes: u64,
    /// 0.1.x files kept because v2 shares them through a hard link.
    pub linked_files: u64,
}

/// Runs once, on a start after the one that completed the migration, so the
/// v2 library has already been reopened from disk. Only removes a 0.1.x file
/// whose v2 counterpart is a different file of the same size, inside a
/// document whose migration was committed; anything else is left alone.
pub fn reclaim_copies(
    storage: &Storage,
    legacy_root: &Path,
    token: &CancellationToken,
) -> Result<Option<ReclaimReport>> {
    if !marked(&storage.connection, "migration:v1:complete")?
        || marked(&storage.connection, RECLAIMED)?
    {
        return Ok(None);
    }
    let mut report = ReclaimReport::default();
    let legacy = legacy_root.join("library");
    if legacy.is_dir() && !fs::symlink_metadata(&legacy)?.file_type().is_symlink() {
        let mut statement = storage.connection.prepare(
            "SELECT substr(metaKey,23) FROM meta WHERE metaKey LIKE 'migration:v1:document:%' AND value='1'",
        )?;
        let ids = statement
            .query_map([], |r| r.get::<_, String>(0))?
            .collect::<std::result::Result<Vec<_>, _>>()?;
        drop(statement);
        let library = storage.directory().join("library");
        for id in ids {
            tasks::check(token)?;
            if files::component(&id).is_err() {
                continue;
            }
            let (old, new) = (legacy.join(&id), library.join(&id));
            if !real_directory(&old)? || !real_directory(&new)? {
                continue;
            }
            for entry in fs::read_dir(&old)? {
                let entry = entry?;
                let name = entry.file_name().to_string_lossy().into_owned();
                let ty = entry.file_type()?;
                if ty.is_dir() && retained_directory(&name) {
                    reclaim_tree(&entry.path(), &new.join(&name), token, &mut report)?;
                } else if ty.is_file() && retained_file(&name) {
                    reclaim_file(&entry.path(), &new.join(&name), &mut report)?;
                }
            }
        }
    }
    storage.connection.execute(
        "INSERT INTO meta(metaKey,value) VALUES (?1,'1') ON CONFLICT(metaKey) DO UPDATE SET value='1'",
        [RECLAIMED],
    )?;
    Ok(Some(report))
}

fn real_directory(path: &Path) -> Result<bool> {
    Ok(match fs::symlink_metadata(path) {
        Ok(metadata) => metadata.is_dir(),
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => false,
        Err(error) => return Err(error.into()),
    })
}

fn reclaim_tree(
    old: &Path,
    new: &Path,
    token: &CancellationToken,
    report: &mut ReclaimReport,
) -> Result<()> {
    if !real_directory(new)? {
        return Ok(());
    }
    for entry in fs::read_dir(old)? {
        tasks::check(token)?;
        let entry = entry?;
        let ty = entry.file_type()?;
        let counterpart = new.join(entry.file_name());
        if ty.is_dir() {
            reclaim_tree(&entry.path(), &counterpart, token, report)?;
        } else if ty.is_file() {
            reclaim_file(&entry.path(), &counterpart, report)?;
        }
    }
    // Only an emptied directory goes; one still holding linked files stays.
    let _ = fs::remove_dir(old);
    Ok(())
}

fn reclaim_file(old: &Path, new: &Path, report: &mut ReclaimReport) -> Result<()> {
    let counterpart = match fs::symlink_metadata(new) {
        Ok(metadata) if metadata.is_file() => metadata,
        Ok(_) => return Ok(()),
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => return Ok(()),
        Err(error) => return Err(error.into()),
    };
    if same_file::is_same_file(old, new)? {
        report.linked_files += 1;
        return Ok(());
    }
    let length = fs::metadata(old)?.len();
    // A size change means v2 rewrote it or the copy is not whole: keep 0.1.x's.
    if counterpart.len() == length {
        fs::remove_file(old)?;
        report.removed_files += 1;
        report.removed_bytes += length;
    }
    Ok(())
}
