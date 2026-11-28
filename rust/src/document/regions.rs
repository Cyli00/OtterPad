//! 块在 PDF 页面上的区域：OCR 坐标按该页 `page_size` 换算成 0–1 的页面比例，
//! Flutter 乘以 PDF 页面尺寸即得显示位置，无需知道 OCR 图像分辨率。

use std::collections::BTreeMap;

use serde::{Deserialize, Serialize};

use super::{
    Block, BlockKind,
    figures::FigureSegment,
    structure::{LayoutBlock, Structure},
};

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct PageRegion {
    pub page: u32,
    pub left: f64,
    pub top: f64,
    pub right: f64,
    pub bottom: f64,
    /// 该区域承载的原文 UTF-16 长度；同一块跨栏/跨页时按它分配译文。
    pub source_length: u64,
}

/// 与 `blocks` 一一对应；没有结构或坐标无效的块得到空列表。
/// 图表根块的 `source_regions` 是图片的视觉框，改用题注所在的整块文字框；
/// 题注只占某个正文块的一部分时没有可信的文字框，该部分不给区域。
pub fn page_regions(
    structure: Option<&Structure>,
    blocks: &[Block],
    figures: &[FigureSegment],
) -> Vec<Vec<PageRegion>> {
    let sizes: BTreeMap<i64, (f64, f64)> = structure
        .map(|s| {
            s.pages
                .iter()
                .filter_map(|p| match p.page_size.as_deref() {
                    Some([w, h]) if w.is_finite() && h.is_finite() && *w > 0.0 && *h > 0.0 => {
                        Some((p.page_index, (*w, *h)))
                    }
                    _ => None,
                })
                .collect()
        })
        .unwrap_or_default();
    let region = |page_index: i64, bbox: &[f64], source_length: usize| {
        let (width, height) = *sizes.get(&page_index)?;
        let [left, top, right, bottom] = bbox else {
            return None;
        };
        let rect = PageRegion {
            page: u32::try_from(page_index).ok()?,
            left: (left / width).clamp(0.0, 1.0),
            top: (top / height).clamp(0.0, 1.0),
            right: (right / width).clamp(0.0, 1.0),
            bottom: (bottom / height).clamp(0.0, 1.0),
            source_length: source_length as u64,
        };
        (rect.right > rect.left && rect.bottom > rect.top).then_some(rect)
    };
    blocks
        .iter()
        .map(|block| {
            if matches!(block.kind, BlockKind::Figure | BlockKind::Table) {
                let Some(figure) = figures.iter().find(|f| f.id == block.id) else {
                    return vec![];
                };
                return caption_blocks(structure, figure)
                    .filter_map(|(page, layout, text)| {
                        region(page, &layout.bbox(), text.encode_utf16().count())
                    })
                    .collect();
            }
            block
                .source_regions
                .iter()
                .filter_map(|r| region(r.page_index, &r.bbox, r.source_length))
                .collect()
        })
        .collect()
}

/// 题注引用中覆盖整个 OCR 块的那些：(页码, 块, 题注文字)。
fn caption_blocks<'a>(
    structure: Option<&'a Structure>,
    figure: &'a FigureSegment,
) -> impl Iterator<Item = (i64, &'a LayoutBlock, &'a str)> {
    figure.caption_refs.iter().filter_map(move |r| {
        let id = r.block_id.as_deref()?;
        let page = structure?
            .pages
            .iter()
            .find(|p| p.page_index == r.page_index)?;
        let layout = page.blocks.iter().find(|b| b.block_id == id)?;
        (!r.text.trim().is_empty() && r.text.trim() == layout.block_content.trim()).then_some((
            r.page_index,
            layout,
            r.text.as_str(),
        ))
    })
}

/// 当前 generation 的 `structure.json`；旧数据没有该文件时返回 None。
pub(crate) fn load_structure(
    directory: &std::path::Path,
) -> crate::error::Result<Option<Structure>> {
    let path = super::extraction_directory(directory)?.join("structure.json");
    if !path.is_file() {
        return Ok(None);
    }
    Ok(Some(serde_json::from_slice(&std::fs::read(path)?)?))
}
