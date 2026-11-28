use pulldown_cmark::{Event, Options, Parser, Tag, TagEnd};
use scraper::{Html, Selector};
use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TableCell {
    pub text: String,
    pub row_span: u32,
    pub col_span: u32,
    pub header: bool,
}
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Table {
    pub rows: Vec<Vec<TableCell>>,
}

impl Table {
    pub fn parse(input: &str) -> Option<Self> {
        if input.to_ascii_lowercase().contains("<table") {
            let html = Html::parse_fragment(input);
            let tables = Selector::parse("table").ok()?;
            let rows = Selector::parse("tr").ok()?;
            let cells = Selector::parse("td, th").ok()?;
            let table = html.select(&tables).next()?;
            let rows = table
                .select(&rows)
                .filter(|row| {
                    row.ancestors()
                        .filter_map(scraper::ElementRef::wrap)
                        .find(|e| e.value().name() == "table")
                        .is_some_and(|p| p.id() == table.id())
                })
                .map(|row| {
                    row.select(&cells)
                        .filter(|cell| {
                            cell.ancestors()
                                .filter_map(scraper::ElementRef::wrap)
                                .find(|e| e.value().name() == "tr")
                                .is_some_and(|p| p.id() == row.id())
                        })
                        .map(|cell| TableCell {
                            text: cell
                                .text()
                                .collect::<Vec<_>>()
                                .join("")
                                .split_whitespace()
                                .collect::<Vec<_>>()
                                .join(" "),
                            row_span: cell
                                .value()
                                .attr("rowspan")
                                .and_then(|s| s.parse().ok())
                                .unwrap_or(1)
                                .clamp(1, 1000),
                            col_span: cell
                                .value()
                                .attr("colspan")
                                .and_then(|s| s.parse().ok())
                                .unwrap_or(1)
                                .clamp(1, 1000),
                            header: cell.value().name() == "th",
                        })
                        .collect()
                })
                .collect::<Vec<_>>();
            return (!rows.is_empty()).then_some(Self { rows });
        }
        let mut rows = Vec::new();
        let mut row = Vec::new();
        let mut cell = None::<String>;
        let mut header = false;
        let mut in_table = false;
        for event in Parser::new_ext(input, Options::ENABLE_TABLES | Options::ENABLE_MATH) {
            match event {
                Event::Start(Tag::Table(_)) => in_table = true,
                Event::End(TagEnd::Table) => break,
                Event::Start(Tag::TableHead) => {
                    header = true;
                }
                Event::Start(Tag::TableRow) => {
                    header = false;
                }
                Event::Start(Tag::TableCell) if in_table => cell = Some(String::new()),
                Event::Text(t) | Event::Code(t) if cell.is_some() => cell.as_mut()?.push_str(&t),
                Event::InlineMath(t) if cell.is_some() => {
                    cell.as_mut()?.push_str(&format!("${t}$"))
                }
                Event::SoftBreak | Event::HardBreak if cell.is_some() => cell.as_mut()?.push(' '),
                Event::End(TagEnd::TableCell) => row.push(TableCell {
                    text: cell.take().unwrap_or_default(),
                    row_span: 1,
                    col_span: 1,
                    header,
                }),
                Event::End(TagEnd::TableHead | TagEnd::TableRow) => {
                    rows.push(std::mem::take(&mut row))
                }
                _ => {}
            }
        }
        (!rows.is_empty()).then_some(Self { rows })
    }

    pub fn text(&self) -> String {
        self.rows
            .iter()
            .map(|row| {
                row.iter()
                    .map(|cell| cell.text.as_str())
                    .collect::<Vec<_>>()
                    .join("\t")
            })
            .collect::<Vec<_>>()
            .join("\n")
    }

    /// 合并单元格展开后的网格：文字只留在左上角，其余位置为空。
    /// 跨行超出表尾的单元格在表尾截断；网格超过 [MAX_GRID_CELLS] 时返回 None。
    fn grid(&self) -> Option<Vec<Vec<&str>>> {
        let mut grid: Vec<Vec<Option<&str>>> = vec![Vec::new(); self.rows.len()];
        for (r, row) in self.rows.iter().enumerate() {
            let mut c = 0;
            for cell in row {
                while grid[r].get(c).is_some_and(Option::is_some) {
                    c += 1;
                }
                let rows = r..(r + cell.row_span as usize).min(self.rows.len());
                let columns = c..c + cell.col_span as usize;
                if rows.end * columns.end > MAX_GRID_CELLS {
                    return None;
                }
                for (rr, line) in grid[rows.clone()].iter_mut().enumerate() {
                    if line.len() < columns.end {
                        line.resize(columns.end, None);
                    }
                    for (cc, slot) in line[columns.clone()].iter_mut().enumerate() {
                        if slot.is_none() {
                            *slot = Some(if rr == 0 && cc == 0 { &cell.text } else { "" });
                        }
                    }
                }
                c = columns.end;
            }
        }
        let width = grid.iter().map(Vec::len).max().unwrap_or(0);
        if width == 0 {
            return None;
        }
        Some(
            grid.into_iter()
                .map(|mut line| {
                    line.resize(width, None);
                    line.into_iter().map(|s| s.unwrap_or("")).collect()
                })
                .collect(),
        )
    }

    fn tsv(&self) -> Option<String> {
        let quote = |text: &str| {
            if text.contains(['\t', '\r', '\n', '"']) {
                format!("\"{}\"", text.replace('"', "\"\""))
            } else {
                text.to_owned()
            }
        };
        Some(
            self.grid()?
                .iter()
                .map(|row| row.iter().map(|t| quote(t)).collect::<Vec<_>>().join("\t"))
                .collect::<Vec<_>>()
                .join("\n"),
        )
    }

    fn markdown(&self) -> Option<String> {
        let escape = |text: &str| {
            text.replace('\\', "\\\\")
                .replace('|', "\\|")
                .replace("\r\n", "<br>")
                .replace('\n', "<br>")
        };
        let grid = self.grid()?;
        let mut lines: Vec<String> = grid
            .iter()
            .map(|row| {
                let cells: Vec<String> = row.iter().map(|t| escape(t)).collect();
                format!("| {} |", cells.join(" | "))
            })
            .collect();
        lines.insert(1, format!("| {} |", vec!["---"; grid[0].len()].join(" | ")));
        Some(lines.join("\n"))
    }

    fn html(&self) -> String {
        let mut out = String::from("<table><tbody>");
        for row in &self.rows {
            out.push_str("<tr>");
            for cell in row {
                let tag = if cell.header { "th" } else { "td" };
                out.push_str(&format!(
                    "<{tag} rowspan=\"{}\" colspan=\"{}\">{}</{tag}>",
                    cell.row_span,
                    cell.col_span,
                    escape_html(&cell.text).replace('\n', "<br>")
                ));
            }
            out.push_str("</tr>");
        }
        out.push_str("</tbody></table>");
        out
    }
}

/// 展开合并单元格后的网格上限，与 0.1.x 相同。
const MAX_GRID_CELLS: usize = 100_000;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum TableFormat {
    Tsv,
    Markdown,
    Html,
}

/// 把表格导出为文本；多张表之间空一行。给出 `caption` 时 Markdown 以题注开头，
/// HTML 输出带标题的完整文档，否则只输出表格片段（供查看器显示）。
pub fn export(tables: &[Table], caption: Option<&str>, format: TableFormat) -> Option<String> {
    if tables.is_empty() {
        return None;
    }
    let caption = caption.map(str::trim).filter(|c| !c.is_empty());
    Some(match format {
        TableFormat::Tsv => tables
            .iter()
            .map(Table::tsv)
            .collect::<Option<Vec<_>>>()?
            .join("\n\n"),
        TableFormat::Markdown => caption
            .map(str::to_owned)
            .into_iter()
            .chain(
                tables
                    .iter()
                    .map(Table::markdown)
                    .collect::<Option<Vec<_>>>()?,
            )
            .collect::<Vec<_>>()
            .join("\n\n"),
        TableFormat::Html => {
            let body = tables
                .iter()
                .map(Table::html)
                .collect::<Vec<_>>()
                .join("\n");
            match caption {
                None => body,
                Some(caption) => {
                    let caption = escape_html(caption);
                    format!(
                        "<!doctype html><html><head><meta charset=\"utf-8\"><title>{caption}</title>\
                         <style>body{{font-family:system-ui;margin:24px}}\
                         table{{border-collapse:collapse;margin-bottom:24px}}\
                         th,td{{border:1px solid #888;padding:8px;white-space:pre-wrap}}</style>\
                         </head><body><h1>{caption}</h1>{body}</body></html>"
                    )
                }
            }
        }
    })
}

fn escape_html(text: &str) -> String {
    let mut out = String::with_capacity(text.len());
    for ch in text.chars() {
        match ch {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&quot;"),
            '\'' => out.push_str("&#39;"),
            _ => out.push(ch),
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn spanned() -> Table {
        Table::parse(
            "<table><tr><th rowspan=\"2\">Group</th><th colspan=\"2\">Score</th></tr>\
             <tr><th>A</th><th>B</th></tr>\
             <tr><td>x|y</td><td>1 2</td><td>say \"hi\"</td></tr></table>",
        )
        .unwrap()
    }

    fn cell(text: &str) -> TableCell {
        TableCell {
            text: text.into(),
            row_span: 1,
            col_span: 1,
            header: false,
        }
    }

    #[test]
    fn tsv_flattens_spans_and_quotes_special_cells() {
        assert_eq!(
            export(&[spanned()], None, TableFormat::Tsv).unwrap(),
            "Group\tScore\t\n\tA\tB\nx|y\t1 2\t\"say \"\"hi\"\"\""
        );
        let special = Table {
            rows: vec![vec![cell("1\t2"), cell("a\nb"), cell("plain")]],
        };
        assert_eq!(
            export(&[special], None, TableFormat::Tsv).unwrap(),
            "\"1\t2\"\t\"a\nb\"\tplain"
        );
    }

    #[test]
    fn markdown_escapes_pipes_and_starts_with_the_caption() {
        assert_eq!(
            export(
                &[spanned()],
                Some(" Table 1. Scores "),
                TableFormat::Markdown
            )
            .unwrap(),
            "Table 1. Scores\n\n| Group | Score |  |\n| --- | --- | --- |\n|  | A | B |\n| x\\|y | 1 2 | say \"hi\" |"
        );
    }

    #[test]
    fn html_keeps_spans_and_escapes_text() {
        let table = Table::parse("| a<b | c |\n| --- | --- |\n| 1 | 2 |").unwrap();
        let fragment = export(std::slice::from_ref(&table), None, TableFormat::Html).unwrap();
        assert_eq!(
            fragment,
            "<table><tbody><tr><th rowspan=\"1\" colspan=\"1\">a&lt;b</th>\
             <th rowspan=\"1\" colspan=\"1\">c</th></tr><tr><td rowspan=\"1\" colspan=\"1\">1</td>\
             <td rowspan=\"1\" colspan=\"1\">2</td></tr></tbody></table>"
        );
        let document = export(&[table], Some("T & U"), TableFormat::Html).unwrap();
        assert!(document.starts_with("<!doctype html>"));
        assert!(document.contains("<h1>T &amp; U</h1>"));
        assert!(document.contains(&fragment));
    }

    #[test]
    fn multiple_tables_are_separated_and_oversized_spans_are_rejected() {
        let small = Table::parse("| a |\n| --- |\n| b |").unwrap();
        assert_eq!(
            export(&[small.clone(), small], None, TableFormat::Tsv).unwrap(),
            "a\nb\n\na\nb"
        );
        let wide = TableCell {
            col_span: 1000,
            ..cell("x")
        };
        let huge = Table {
            rows: vec![vec![wide]; 101],
        };
        assert_eq!(export(&[huge], None, TableFormat::Tsv), None);
        assert_eq!(export(&[], None, TableFormat::Html), None);
    }
}
