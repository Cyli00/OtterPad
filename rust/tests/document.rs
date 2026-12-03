use otter_core::{
    document::{BlockKind, DocumentModel, Table, utf16_slice},
    migrate::legacy_hash,
};

#[test]
fn anchor_offsets_follow_utf16_and_ambiguous_quotes_stay_unlocated() {
    let model = DocumentModel::from_markdown("# 标题\n\nA 🦦 quoted phrase end.");
    let paragraph = &model.blocks[1];
    assert_eq!(utf16_slice(&paragraph.text, 2, 3), None); // Half of an emoji is invalid.
    let anchor = model.anchor(&paragraph.id, 5, 18).unwrap();
    assert_eq!(anchor.quote, "quoted phrase");
    let changed =
        DocumentModel::from_markdown("# 标题\n\nA 🦦 quoted phrase end. Additional sentence.");
    let located = changed.resolve(&anchor).unwrap();
    assert_eq!(located.start, 5);
    assert_eq!(located.block_id, changed.blocks[1].id);
    let mut ambiguous = anchor.clone();
    ambiguous.block_id = "missing".into();
    ambiguous.prefix.clear();
    ambiguous.suffix.clear();
    let repeated = DocumentModel::from_markdown("quoted phrase\n\nquoted phrase");
    assert!(repeated.resolve(&ambiguous).is_none());
}

#[test]
fn blocks_keep_inline_math_styles_table_spans_and_stable_identities() {
    let source = "# Heading\n\n**Bold** *italic* $x^2$ and `code` [link](https://example.org).\n\n- one\n- two\n\n> quote\n\n$$E=mc^2$$\n\n| A | B |\n|---|---|\n| 1 | 2 |";
    let model = DocumentModel::from_markdown(source);
    assert_eq!(
        model
            .blocks
            .iter()
            .map(|b| b.kind.clone())
            .collect::<Vec<_>>(),
        vec![
            BlockKind::Heading,
            BlockKind::Paragraph,
            BlockKind::List,
            BlockKind::Quote,
            BlockKind::Equation,
            BlockKind::Table
        ]
    );
    let paragraph = &model.blocks[1];
    assert!(
        paragraph
            .runs
            .iter()
            .any(|r| r.math.as_deref() == Some("x^2"))
    );
    assert!(paragraph.runs.iter().any(|r| r.bold && r.text == "Bold"));
    assert_eq!(
        paragraph.text,
        paragraph
            .runs
            .iter()
            .map(|r| r.text.as_str())
            .collect::<String>()
    );
    let rebuilt = DocumentModel::from_markdown(&format!("New introduction.\n\n{source}"));
    assert_eq!(rebuilt.blocks[2].id, paragraph.id);
    let table = Table::parse(
        "<table><tr><th colspan='2'>A</th></tr><tr><td rowspan='2'>B</td><td>C</td></tr></table>",
    )
    .unwrap();
    assert_eq!(table.rows[0][0].col_span, 2);
    assert_eq!(table.rows[1][0].row_span, 2);
    assert!(table.rows[0][0].header);
    assert_eq!(
        model.blocks.last().unwrap().table.as_ref().unwrap().text(),
        "A\tB\n1\t2"
    );
}

#[test]
fn inline_math_with_inner_spaces_is_trimmed_like_legacy_reader() {
    let model = DocumentModel::from_markdown(
        "Loss $ x^2 + y $ falls, $$a$$ keep text $$b$$ and $$ E = mc^2 $$.",
    );
    let runs = &model.blocks[0].runs;
    let math = runs
        .iter()
        .filter_map(|r| r.math.as_deref())
        .collect::<Vec<_>>();
    assert_eq!(math, ["x^2 + y", "a", "b", " E = mc^2 "]);
    assert!(
        runs.iter()
            .any(|r| r.math.is_none() && r.text.contains("keep text"))
    );
    assert_eq!(runs[0].text, "Loss ");
    assert_eq!(runs[1].text, "$x^2 + y$");
}

#[test]
fn legacy_translation_hash_matches_dart_vm_reference_including_surrogates() {
    for (source, expected) in [
        ("", "0_1"),
        ("a", "1_a2e9442"),
        ("hello", "5_8fd181b"),
        ("自然语言", "4_3df6eac4"),
        ("🦦 a", "4_3311d40e"),
        ("Paragraph $x$", "13_46a4ef7"),
    ] {
        assert_eq!(legacy_hash(source), expected);
    }
}

#[test]
fn references_follow_numbered_items_and_stop_at_next_section() {
    let model = DocumentModel::from_markdown(
        "# Intro\n\nBody text.\n\n## 7. References\n\n1. LeCun, Y. Deep learning. Nature (2015).\n\n[2] Hinton, G. Reducing dimensionality. Science 2006.\n\n## Appendix\n\n3. Not a reference.\n",
    );
    let references = otter_core::document::references::references(&model.blocks);
    assert_eq!(
        references
            .iter()
            .map(|r| (r.number, r.numbered))
            .collect::<Vec<_>>(),
        [(1, true), (2, true)]
    );
    assert_eq!(
        references[0].text,
        "LeCun, Y. Deep learning. Nature (2015)."
    );
    assert!(model.blocks.iter().any(|b| b.id == references[1].block_id));
}

#[test]
fn references_without_numbers_keep_citation_like_paragraphs() {
    let model = DocumentModel::from_markdown(
        "## References\n\nBengio, Y., Courville, A. Representation learning (2013).\n\nshort\n\nThis paragraph has no year or link at all in it.\n",
    );
    let references = otter_core::document::references::references(&model.blocks);
    assert_eq!(references.len(), 1);
    assert_eq!(references[0].number, 1);
    assert!(!references[0].numbered);
}

#[test]
fn block_regions_are_page_fractions_and_skip_pages_without_size() {
    let structure: otter_core::document::structure::Structure =
        serde_json::from_value(serde_json::json!({"pages": [
            {"page_index": 0, "markdown": "", "images": {}, "page_size": [1000.0, 2000.0],
             "blocks": [{"block_id": "1", "block_label": "text",
                         "block_bbox": [100.0, 200.0, 600.0, 400.0],
                         "block_content": "A paragraph that will be translated."}]},
            {"page_index": 1, "markdown": "", "images": {}, "page_size": null,
             "blocks": [{"block_id": "2", "block_label": "text",
                         "block_bbox": [1.0, 2.0, 3.0, 4.0],
                         "block_content": "No page size on this page."}]}
        ]}))
        .unwrap();
    let model = DocumentModel::from_structure(&structure);
    let regions = otter_core::document::regions::page_regions(
        Some(&structure),
        &model.blocks,
        &model.figures,
    );
    assert_eq!(regions.len(), model.blocks.len());
    let first = &regions[0][0];
    assert_eq!(first.page, 0);
    assert_eq!(
        (first.left, first.top, first.right, first.bottom),
        (0.1, 0.1, 0.6, 0.2)
    );
    assert!(regions[1].is_empty());
    assert!(
        otter_core::document::regions::page_regions(None, &model.blocks, &model.figures)
            .iter()
            .all(Vec::is_empty)
    );
}

#[test]
fn figure_regions_cover_the_caption_text_not_the_image() {
    let structure: otter_core::document::structure::Structure =
        serde_json::from_value(serde_json::json!({"pages": [
            {"page_index": 0, "markdown": "", "images": {}, "page_size": [1000.0, 1000.0],
             "blocks": [
                {"block_id": "1", "block_label": "image",
                 "block_bbox": [100.0, 100.0, 900.0, 500.0], "block_content": ""},
                {"block_id": "2", "block_label": "figure_title",
                 "block_bbox": [100.0, 520.0, 900.0, 580.0],
                 "block_content": "Figure 1. Accuracy of the model on every benchmark."},
                {"block_id": "3", "block_label": "text",
                 "block_bbox": [100.0, 600.0, 900.0, 900.0],
                 "block_content": "Body text that follows the figure on the same page."}
             ]}
        ]}))
        .unwrap();
    let model = DocumentModel::from_structure(&structure);
    let regions = otter_core::document::regions::page_regions(
        Some(&structure),
        &model.blocks,
        &model.figures,
    );
    let root = model
        .blocks
        .iter()
        .position(|b| b.kind == otter_core::document::BlockKind::Figure && b.owner_id.is_none())
        .expect("figure root block");
    let caption = &regions[root];
    assert_eq!(caption.len(), 1);
    assert_eq!(
        (
            caption[0].left,
            caption[0].top,
            caption[0].right,
            caption[0].bottom
        ),
        (0.1, 0.52, 0.9, 0.58)
    );
    assert_eq!(
        caption[0].source_length,
        "Figure 1. Accuracy of the model on every benchmark."
            .encode_utf16()
            .count() as u64
    );
}

#[test]
fn list_markers_survive_as_text_like_the_source() {
    let text = |markdown: &str| {
        otter_core::document::inline_runs(markdown)
            .into_iter()
            .map(|r| r.text)
            .collect::<String>()
    };
    assert_eq!(text("2. Method"), "2. Method");
    assert_eq!(text("1) Detail"), "1) Detail");
    assert_eq!(text("3. first\n4. second"), "3. first\n4. second");
    assert_eq!(text("- one\n- two"), "• one\n• two");
}

/// 代码与 1.8 的 algorithm 块原样保留缩进与符号，不当 Markdown 解析。
#[test]
fn code_and_algorithm_blocks_keep_their_text_verbatim() {
    let raw = serde_json::json!([{"page_size":[600,800],"markdown":{"text":""},"prunedResult":{
    "parsing_res_list":[
        {"block_id":"a","block_label":"algorithm","block_bbox":[1,2,300,40],
         "block_content":"Algorithm 1 Train\n  for x in data:\n    loss = *weights * x_i  # update\n"},
        {"block_id":"c","block_label":"code","block_bbox":[1,50,300,90],
         "block_content":"```python\ndef f(a):\n    return a**2\n```"},
    ]}}]);
    let model = DocumentModel::from_structure(
        &otter_core::document::structure::Structure::from_value(&raw).unwrap(),
    );
    assert_eq!(model.blocks[0].kind, BlockKind::Code);
    assert_eq!(
        model.blocks[0].text,
        "Algorithm 1 Train\n  for x in data:\n    loss = *weights * x_i  # update"
    );
    assert!(model.blocks[0].runs.iter().all(|r| r.code));
    assert_eq!(model.blocks[1].text, "def f(a):\n    return a**2");
}

/// 正文里的裸网址变成链接，句末标点不算进链接；已有的 Markdown 链接不重复处理。
#[test]
fn bare_urls_in_text_become_links() {
    let model = DocumentModel::from_markdown(
        "Code is at https://github.com/Cyli00/OtterPad. See www.paddleocr.ai, or [docs](https://example.org/a) and `https://not.a/link`.",
    );
    let links: Vec<_> = model.blocks[0]
        .runs
        .iter()
        .filter_map(|r| r.link.as_deref().map(|l| (r.text.as_str(), l)))
        .collect();
    assert_eq!(
        links,
        vec![
            (
                "https://github.com/Cyli00/OtterPad",
                "https://github.com/Cyli00/OtterPad"
            ),
            ("www.paddleocr.ai", "https://www.paddleocr.ai"),
            ("docs", "https://example.org/a"),
        ]
    );
    assert_eq!(
        model.blocks[0].text,
        "Code is at https://github.com/Cyli00/OtterPad. See www.paddleocr.ai, or docs and https://not.a/link."
    );
}
