use super::Backend;
use crate::{
    error::{ErrorCode, OtterError, Result},
    library,
    pdf::{Bitmap, DocumentInfo, PdfChar, RenderRequest},
    tasks::cancellable,
};

pub fn align_pdf_text(
    source: String,
    characters: Vec<PdfChar>,
    regions: Vec<crate::pdf::geometry::LayoutRegion>,
) -> Result<crate::pdf::geometry::Alignment> {
    crate::pdf::geometry::align_regions(&source, &characters, &regions)
}
pub fn pdf_selection_rectangles(
    characters: Vec<PdfChar>,
    start: u64,
    end: u64,
) -> Result<Vec<crate::pdf::geometry::Rect>> {
    let start = usize::try_from(start)
        .map_err(|_| OtterError::new(ErrorCode::InvalidArgument, "selection start range"))?;
    let end = usize::try_from(end)
        .map_err(|_| OtterError::new(ErrorCode::InvalidArgument, "selection end range"))?;
    Ok(crate::pdf::geometry::selection_rects(
        &characters,
        start,
        end,
    ))
}
pub fn search_pdf_text(
    characters: Vec<PdfChar>,
    query: String,
    case_sensitive: bool,
) -> Vec<crate::pdf::geometry::SearchHit> {
    crate::pdf::geometry::search(&characters, &query, case_sensitive)
}
pub fn hit_test_pdf(characters: Vec<PdfChar>, x: f32, y: f32, tolerance: f32) -> Option<u32> {
    crate::pdf::geometry::hit_test(&characters, x, y, tolerance)
}
pub fn layout_pdf_translation(
    input: crate::pdf::geometry::TranslationLayout,
) -> Result<Vec<crate::pdf::geometry::PositionedLine>> {
    crate::pdf::geometry::layout_translation(&input)
}

pub fn layout_shaped_pdf_translation(
    input: crate::pdf::shaping::ShapedTranslationInput,
) -> Result<Vec<crate::pdf::shaping::ShapedLine>> {
    crate::pdf::shaping::layout(&input)
}

/// 一个文档块：原文（锚点所用的 `Block.text`）与它在 PDF 上的区域（PDF 点）。
pub struct PdfTextBlock {
    pub id: String,
    pub text: String,
    pub regions: Vec<crate::pdf::geometry::LayoutRegion>,
}
/// 块原文的一个字符落在 PDF 的哪个字形上。
pub struct PdfBlockGlyph {
    /// 块原文中的 UTF-16 区间。
    pub source_start: u32,
    pub source_end: u32,
    /// 该页字符列表中的序号（与 `pdf_characters` 一致）。
    pub index: u32,
    pub bounds: crate::pdf::geometry::Rect,
}
pub struct PdfBlockGlyphs {
    pub block_id: String,
    pub glyphs: Vec<PdfBlockGlyph>,
}

/// 两个已对齐字形之间最多补几个未对上的 PDF 字符。
const MAX_GLYPH_GAP: u32 = 16;

/// 块跨页时其余页的字符也参与对齐，只返回落在 `page` 上的字形；对不上的块不返回。
/// 夹在两个已对齐字形之间、序号相距不远的 PDF 字符（空格、OCR 识别差异的字符）
/// 记到两者之间的原文区间，标注和选区因此连成整行，不会在词间断开。
fn page_glyphs(
    blocks: &[PdfTextBlock],
    chars: &[PdfChar],
    page: u32,
) -> Result<Vec<PdfBlockGlyphs>> {
    let on_page: std::collections::HashMap<u32, &PdfChar> = chars
        .iter()
        .filter(|c| c.page == page && c.bounds.valid())
        .map(|c| (c.index, c))
        .collect();
    let mut result = Vec::new();
    for block in blocks {
        let alignment = crate::pdf::geometry::align_regions(&block.text, chars, &block.regions)?;
        if !alignment.located {
            continue;
        }
        let aligned: Vec<_> = alignment
            .characters
            .into_iter()
            .filter(|c| c.page == page)
            .collect();
        let mut glyphs = Vec::with_capacity(aligned.len());
        for (i, c) in aligned.iter().enumerate() {
            glyphs.push(PdfBlockGlyph {
                source_start: c.source_start as u32,
                source_end: c.source_end as u32,
                index: c.pdf_index,
                bounds: c.bounds,
            });
            let Some(next) = aligned.get(i + 1) else {
                continue;
            };
            if next.pdf_index <= c.pdf_index + 1 || next.pdf_index - c.pdf_index > MAX_GLYPH_GAP {
                continue;
            }
            for index in c.pdf_index + 1..next.pdf_index {
                if let Some(gap) = on_page.get(&index) {
                    glyphs.push(PdfBlockGlyph {
                        source_start: c.source_end as u32,
                        source_end: (next.source_start.max(c.source_end)) as u32,
                        index,
                        bounds: gap.bounds,
                    });
                }
            }
        }
        if !glyphs.is_empty() {
            result.push(PdfBlockGlyphs {
                block_id: block.id.clone(),
                glyphs,
            });
        }
    }
    Ok(result)
}

impl Backend {
    /// 把一页上的文档块与 PDF 字形对齐，供 PDF 视图绘制标注、把选区换算成块锚点。
    pub async fn align_pdf_page(
        &self,
        handle: u64,
        page: u32,
        blocks: Vec<PdfTextBlock>,
        task_id: String,
    ) -> Result<Vec<PdfBlockGlyphs>> {
        let task = self.runtime.tasks.begin(task_id)?;
        let _lease = cancellable(&task.token, async {
            Ok(self.runtime.operations.read().await)
        })
        .await?;
        let mut pages: Vec<u32> = blocks
            .iter()
            .flat_map(|b| b.regions.iter().map(|r| r.page))
            .chain([page])
            .collect();
        pages.sort_unstable();
        pages.dedup();
        let token = task.token.clone();
        let chars = self
            .runtime
            .call(&task.token, "align_pdf_page", move |state| {
                let pdf = state.pdf()?;
                let mut chars = Vec::new();
                for p in pages {
                    chars.extend(pdf.characters(handle, p, &token)?);
                }
                Ok(chars)
            })
            .await?;
        // 对齐是纯计算，放到阻塞线程池，不占住持有 PDFium 的工作线程。
        crate::tasks::blocking(&task.token, move || page_glyphs(&blocks, &chars, page)).await
    }
    pub async fn open_pdf(
        &self,
        document: String,
        password: Option<String>,
        task_id: String,
    ) -> Result<DocumentInfo> {
        let task = self.runtime.tasks.begin(task_id)?;
        let _lease = cancellable(&task.token, async {
            Ok(self.runtime.operations.read().await)
        })
        .await?;
        let token = task.token.clone();
        self.runtime
            .call(&task.token, "open_pdf", move |state| {
                let storage = state.storage()?;
                if storage.document(&document)?.is_none() {
                    return Err(OtterError::new(ErrorCode::NotFound, "PDF document missing"));
                }
                let path = library::document_directory(storage, &document)?.join("source.pdf");
                let info = state.pdf()?.open(&path, password.as_deref(), &token)?;
                state.pdf_documents.insert(info.handle, document);
                Ok(info)
            })
            .await
    }
    pub async fn close_pdf(&self, handle: u64) -> Result<bool> {
        let _lease = self.runtime.operations.read().await;
        self.runtime
            .call(&Default::default(), "close_pdf", move |state| {
                state.pdf_documents.remove(&handle);
                state.pdf()?.close(handle)
            })
            .await
    }
    pub async fn render_pdf_tile(&self, request: RenderRequest, task_id: String) -> Result<Bitmap> {
        let task = self.runtime.tasks.begin(task_id)?;
        let _lease = cancellable(&task.token, async {
            Ok(self.runtime.operations.read().await)
        })
        .await?;
        let token = task.token.clone();
        self.runtime
            .call(&task.token, "render_pdf_tile", move |state| {
                state.pdf()?.render(&request, &token)
            })
            .await
    }
    pub async fn pdf_characters(
        &self,
        handle: u64,
        page: u32,
        task_id: String,
    ) -> Result<Vec<PdfChar>> {
        let task = self.runtime.tasks.begin(task_id)?;
        let _lease = cancellable(&task.token, async {
            Ok(self.runtime.operations.read().await)
        })
        .await?;
        let token = task.token.clone();
        self.runtime
            .call(&task.token, "pdf_characters", move |state| {
                state.pdf()?.characters(handle, page, &token)
            })
            .await
    }
    /// 单页搜索（不区分大小写）。Dart 逐页调用，字符不跨 FFI，渲染请求可插在页与页之间。
    pub async fn search_pdf_page(
        &self,
        handle: u64,
        page: u32,
        query: String,
        task_id: String,
    ) -> Result<Vec<crate::pdf::geometry::SearchHit>> {
        let task = self.runtime.tasks.begin(task_id)?;
        let _lease = cancellable(&task.token, async {
            Ok(self.runtime.operations.read().await)
        })
        .await?;
        let token = task.token.clone();
        self.runtime
            .call(&task.token, "search_pdf_page", move |state| {
                let chars = state.pdf()?.characters(handle, page, &token)?;
                Ok(crate::pdf::geometry::search(&chars, &query, false))
            })
            .await
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::pdf::geometry::{LayoutRegion, Rect};

    fn glyph(page: u32, index: u32, text: &str, left: f32) -> PdfChar {
        PdfChar {
            page,
            index,
            utf16_start: index as usize,
            utf16_end: index as usize + 1,
            text: text.into(),
            bounds: Rect {
                left,
                top: 10.0,
                right: left + 5.0,
                bottom: 20.0,
            },
        }
    }

    fn region(page: u32) -> LayoutRegion {
        LayoutRegion {
            page,
            bounds: Rect {
                left: 0.0,
                top: 0.0,
                right: 100.0,
                bottom: 100.0,
            },
        }
    }

    #[test]
    fn cross_page_blocks_align_against_both_pages_but_return_only_the_requested_one() {
        let chars: Vec<_> = "abcd"
            .chars()
            .enumerate()
            .map(|(i, c)| glyph(0, i as u32, &c.to_string(), i as f32 * 6.0))
            .chain(
                "ef".chars()
                    .enumerate()
                    .map(|(i, c)| glyph(1, i as u32, &c.to_string(), i as f32 * 6.0)),
            )
            .collect();
        let blocks = [
            PdfTextBlock {
                id: "split".into(),
                text: "ab cd ef".into(),
                regions: vec![region(0), region(1)],
            },
            PdfTextBlock {
                id: "absent".into(),
                text: "nothing like this".into(),
                regions: vec![region(0)],
            },
        ];
        let second = page_glyphs(&blocks, &chars, 1).unwrap();
        assert_eq!(second.len(), 1);
        assert_eq!(second[0].block_id, "split");
        assert_eq!(
            second[0]
                .glyphs
                .iter()
                .map(|g| (g.source_start, g.source_end, g.index))
                .collect::<Vec<_>>(),
            [(6, 7, 0), (7, 8, 1)]
        );
        let first = page_glyphs(&blocks, &chars, 0).unwrap();
        assert_eq!(first[0].glyphs.len(), 4);
        assert_eq!(first[0].glyphs[2].source_start, 3);
    }

    #[test]
    fn unmatched_glyphs_between_aligned_ones_fill_the_gap() {
        // PDF 里是 "ab c-d"：空格与 OCR 没有的连字符夹在已对齐的字形之间。
        let chars: Vec<_> = ["a", "b", " ", "c", "-", "d"]
            .iter()
            .enumerate()
            .map(|(i, t)| glyph(0, i as u32, t, i as f32 * 6.0))
            .collect();
        let blocks = [PdfTextBlock {
            id: "b".into(),
            text: "ab cd".into(),
            regions: vec![region(0)],
        }];
        let glyphs = &page_glyphs(&blocks, &chars, 0).unwrap()[0].glyphs;
        let mut found: Vec<_> = glyphs
            .iter()
            .map(|g| (g.index, g.source_start, g.source_end))
            .collect();
        found.sort_unstable();
        assert_eq!(
            found,
            [
                (0, 0, 1),
                (1, 1, 2),
                (2, 2, 3),
                (3, 3, 4),
                (4, 4, 4),
                (5, 4, 5)
            ]
        );
    }
}
