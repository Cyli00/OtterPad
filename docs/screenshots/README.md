# README 截图

> 2026-12-05 起 README 的「界面预览 / Screenshots」一节改用宣传视频，见 [`docs/media/README.md`](../media/README.md)。本目录截图不再被 README 引用，继续用于 `website/` 的预览图。

2026-09-15 采集，统一使用浅色主题，原图为不透明 PNG。README 分「移动端 / 桌面端」两节，全部截图放进表格，每张图配一行加粗标题：移动端 2×2 网格，固定展示宽度 280；桌面端首图跨两列铺满正文宽度，其余两列并排，不设固定宽度。桌面端保留原始截图，移动端套用 iPhone 17 Pro 风格的设备外框，由 `uv run --with pillow scripts/frame_screenshots.py` 从同名原图生成：机框抗锯齿，机身外透明且不带投影，适配 GitHub 深浅两种主题。中英文 README 版式一致，仅标题语言与语言相关截图不同。

| 节 | 标题 | 图片 |
| --- | --- | --- |
| 移动端 | PDF 阅读 | `mobile-pdf-framed.png` |
| 移动端 | 双语重排 | `mobile-reading-bilingual-framed.png` |
| 移动端 | 图表提取 | `mobile-figures-framed.png` |
| 移动端 | 全文问答 | `mobile-ai-framed.png`（中文 README）、`mobile-ai-en-framed.png`（英文 README） |
| 桌面端 | 文献库 | `desktop-library.png`（中文 README）、`desktop-library-en.png`（英文 README） |
| 桌面端 | PDF 双排对照 | `desktop-pdf-bilingual.png` |
| 桌面端 | 重排阅读与图表侧栏 | `desktop-reading.png` |

`mobile-ai.png`、`mobile-ai-en.png` 等未套外框的原图保留作素材，README 不再引用。

手机截图来自 2203121C，安装版本为 0.1.3，不能作为 0.1.5 移动端验收凭据。手机原图通过 ADB `exec-out screencap -p` 取得；桌面原图来自用户指定的运行中 Windows 应用。已有翻译缓存用于展示，采集时未发起翻译或 AI 问答请求。更新时请只截阅读界面，避开个人配置、密钥与通知。
