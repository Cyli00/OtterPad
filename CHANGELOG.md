# 更新记录

每个版本用 `<!-- release:en -->` 与 `<!-- release:zh -->` 分成英文、中文两段。`scripts/prepare_release.sh` 会把英文安装包放在这两段之前。

## [0.2.3]

<!-- release:en -->

### Fixed

- Reading progress is saved as soon as the app goes to the background. Before, closing the app from recent apps right after scrolling could reopen the document at the previous position.
- On phones, the reader's top toolbar no longer covers the status bar after the toolbars are hidden.

<!-- release:zh -->

### 修复

- 应用切到后台时立即保存阅读进度。此前刚滚动完就从最近任务里划掉应用，重新打开时会回到之前的位置。
- 在手机上，阅读器收起工具栏后，顶栏不再盖住状态栏。

## [0.2.2]

<!-- release:en -->

### Changed

- Showing or hiding the reader's toolbars by tapping the page is smooth. The bars slide over the text instead of re-laying out the document on every frame. In scroll mode, text now scrolls under the top bar.
- Opening the docked side pane and changing the accent colour in the reader no longer stutter. During an accent or light/dark change, the reader's text and link colours update when the animation ends.
- Library covers load faster and use less memory, and scrolling the library is smoother.
- Ask AI answers stream more smoothly when earlier answers are on screen.
- The Ask AI orb stays still when idle and only turns while the AI is thinking, so an open chat no longer redraws the screen constantly.
- Backup, PDF download and update download use less CPU while reporting progress.

<!-- release:zh -->

### 变更

- 点按页面显示或隐藏阅读器工具栏变得流畅。工具栏从正文上方滑过，不再每一帧都重新排版。滚动模式下，正文会从顶栏下方滚过。
- 打开停靠侧栏、在阅读器中更换强调色时不再卡顿。强调色或深浅色切换动画期间，正文和链接颜色在动画结束时更新。
- 文献库封面加载更快、占用内存更少，滚动文献库更顺滑。
- 屏幕上已有历史回答时，问 AI 的新回答输出更流畅。
- 问 AI 光球空闲时保持静止，只在 AI 思考时转动，打开对话时不再持续重绘屏幕。
- 备份、PDF 下载和更新下载在报告进度时占用更少 CPU。

## [0.2.1]

<!-- release:en -->

### Added

- OCR settings let you choose the PaddleOCR recognition model. PaddleOCR-VL 1.8 is the default, and extraction uses 1.6 while the cloud service does not offer 1.8 yet. With 1.8, the reader's outline follows the heading levels it recognizes, and Layout Deformation Correction can be turned on.
- Links in the reader open when you tap them, and bare web addresses become links. Code and algorithm blocks keep their original text, and tables use a three-line style with formulas rendered in cells.

### Changed

- Upgrading from 0.1.x links your files instead of copying them, so the upgrade no longer needs about twice your library's disk space.
- Where an upgrade from 0.1.x left two copies of a file (0.2.0 always copied, and a 0.1.x folder on another drive still needs a copy), the 0.1.x copy is deleted on the next start to free the space. A file is deleted only when your library holds a copy of the same size, and files shared with your library through a link are kept. 0.1.x can no longer open the deleted files.
- Floating bars (bottom navigation, reader toolbar, Ask AI composer) use a solid surface instead of a blurred glass effect. The setting is now called "Floating bars". The reader's bottom bar is see-through with a light blur, so the text underneath stays visible.
- One font is used across the app, replacing the serif headings. The home screen is back to a one-line header without the date or library counts.
- On phones, the collection editor uses a single column, its preview matches the real collection card, and the dialog stays above the keyboard.
- On desktop, the Ask AI model picker fits inside the Ask AI panel and is only as tall as its list.
- Installers are smaller.

### Fixed

- On Android, checking for updates, OCR, translation, Ask AI, web search, metadata lookup, PDF downloads, Zotero and sync no longer fail. 0.2.0 could not verify HTTPS certificates on Android.
- Collection cards no longer show their count twice.

### Upgrade notes

- On Android, 0.2.0 cannot check for updates. Download the APK for this version from the release page and install it over 0.2.0; your library is kept.

<!-- release:zh -->

### 新增

- OCR 设置可以选择 PaddleOCR 识别模型。默认使用 PaddleOCR-VL 1.8，云端暂未开放 1.8 时自动改用 1.6 提取。使用 1.8 时，阅读器目录按它识别的标题层级排列，并可开启版面形变矫正。
- 阅读器中的链接点按即可打开，裸露的网址也会变成链接。代码和算法块保留原文，表格以三线表呈现，单元格内的公式正常渲染。

### 变更

- 从 0.1.x 升级时改为链接文件而不是复制，升级不再需要约两倍的文献库磁盘空间。
- 从 0.1.x 升级后同一文件留有两份时（0.2.0 一律复制；0.1.x 文件夹在另一块磁盘上时仍需复制），下次启动会删除 0.1.x 那一份以释放空间。只有文献库里有同样大小的副本时才会删除，通过链接与文献库共用的文件保留。删除后，0.1.x 无法再打开这些文件。
- 悬浮底栏（底部导航、阅读器工具栏、问 AI 输入框）改用实心表面，不再使用模糊玻璃效果。设置项改名为「悬浮底栏」。阅读器底栏改为半透明磨砂，透出底下的正文。
- 全应用统一使用一种字体，取代衬线标题。首页恢复单行标题栏，不再显示日期和文献库计数。
- 手机上的收藏集编辑器改为单列布局，预览与实际收藏集卡片一致，弹窗不再被键盘遮挡。
- 桌面端问 AI 的模型选择框收在问 AI 面板内，高度随列表长短变化。
- 安装包更小。

### 修复

- Android 上的检查更新、OCR、翻译、问 AI、联网搜索、元数据查询、PDF 下载、Zotero 和同步不再失败。0.2.0 在 Android 上无法校验 HTTPS 证书。
- 收藏集卡片不再重复显示数量。

### 升级说明

- Android 上的 0.2.0 无法检查更新。请在发布页下载本版本的 APK，直接覆盖安装 0.2.0，文献库会保留。

## [0.2.0]

<!-- release:en -->

### Changed

- OtterPad now runs on a new Rust core for the library, search, PDF, extraction, translation, Ask AI and backups. The reader no longer uses a WebView, so Windows no longer needs the WebView2 Runtime.
- Your 0.1.x library moves over automatically the first time you open 0.2.0, including documents, highlights and notes, translations, Ask AI chats, favorites and reading history. Your 0.1.x files are left in place and are not changed.
- API keys and passwords saved in 0.1.x are not carried over. Enter them again in Settings after updating.

### Added

- A new native reader with a docked outline that lists contents, figures and references.
- PDF view renders pages directly, lets you select and copy text, and can show translations over the original page.
- A new look across the app, with six theme styles, a redesigned library and shelf, a redesigned Ask AI panel, and floating glass bars that you can turn off in General settings.
- Backups can include your API keys and passwords, encrypted with a password you set in backup settings.

### Improved

- Full-document translation adjusts how many requests it sends at once to the provider's rate limits.
- Heading levels, list numbers and figure captions are recognized more accurately.

<!-- release:zh -->

### 变更

- OtterPad 改用全新的 Rust 内核处理文献库、检索、PDF、解析、翻译、问 AI 和备份。阅读器不再使用 WebView，Windows 也不再需要 WebView2 Runtime。
- 首次打开 0.2.0 时会自动迁移 0.1.x 的文献库，包括文献、高亮与笔记、译文、问 AI 会话、收藏和阅读历史。0.1.x 的文件保留在原处，不会被改动。
- 0.1.x 保存的 API Key 和密码不会迁移，更新后请在设置里重新填写。

### 新增

- 全新原生阅读器，侧边目录面板可查看正文目录、图表和参考文献。
- PDF 视图直接渲染页面，支持选择和复制文字，并可在原页面上叠加译文。
- 全新界面，提供六种主题风格，重新设计了文献库、书架和问 AI 面板，悬浮玻璃栏可在通用设置里关闭。
- 备份可以附带 API Key 和密码，用你在备份设置里设定的口令加密。

### 改进

- 全文翻译会按服务商的速率限制调整同时发送的请求数。
- 标题层级、列表编号和图表题注识别更准确。

## [0.1.9]

<!-- release:en -->

### Fixed

- System back during translation or while a reading file is still loading no longer freezes the reader. Page turns and refresh also finish while a task snackbar is visible.
- Long PDF extraction keeps earlier pages for MinerU and PaddleOCR. A later page range no longer replaces the text that came before it.

<!-- release:zh -->

### 修复

- 翻译进行中，或阅读文件仍在加载时，按系统返回不再让阅读器卡住。任务提示显示时，翻页和刷新也能完成。
- 长 PDF 提取会保留 MinerU 与 PaddleOCR 前面的页面。后一段页码不再覆盖前面的正文。

## [0.1.8]

<!-- release:en -->

### Added

- Added Persian (فارسی) as a translation target.
- Reader and PDF translations use a right-to-left layout for Persian and Arabic.

### Fixed

- Formulas, code, and tables stay left to right inside right-to-left translations, so math, code, and table columns are not reordered (Fixes #3).

<!-- release:zh -->

### 新增

- 翻译目标语言新增波斯语（فارسی）。
- 阅读器与 PDF 译文对波斯语和阿拉伯语使用从右向左排版。

### 修复

- 从右向左的译文里，公式、代码和表格保持从左向右，数学符号、代码片段和表格列不会被重排（Fixes #3）。

## [0.1.7]

<!-- release:en -->

### Improved

- Improved motion and transitions for navigation, onboarding, and the reader, and added support for the reduce-motion setting.
- Unified the settings page layout and field styling, and moved the web search settings.
- Improved task progress and result notifications, reader controls, and figure display.
- Updated the macOS app icon and improved the CocoaPods build setup.

### Fixed

- Fixed PDF translation readability, and fonts not following the display settings.
- Improved Claude model thinking parameters, streaming output length, and refusal handling.

### Other

- Removed paper export and AI figure repair.

<!-- release:zh -->

### 优化

- 优化导航、引导和阅读器的动效与过渡，并支持减少动态效果设置。
- 统一设置页面布局和输入框样式，调整网络搜索设置的位置。
- 改进任务进度与结果提示、阅读器控件及图表展示。
- 更新 macOS 应用图标并改进 CocoaPods 构建配置。

### 修复

- 修复 PDF 译文可读性及字体跟随设置的问题。
- 改进 Claude 模型的思考参数、流式输出长度和拒绝回复处理。

### 其他

- 移除文献导出和 AI 图表修复功能。

## [0.1.6]

<!-- release:en -->

### Added

- The figure gallery can use tables from parse results, and figures can be exported or copied.
- Desktop builds can discover system fonts, and display settings can choose the app font.
- The website adds Chinese and English landing pages and a usage guide.

### Improved

- Improved how figures relate to full captions, including cropping and the reader layout.
- Improved the reader dock, WebView lifecycle, and expand interactions so switching flickers less.
- Improved the caption-translation preview and navigation hints so explanations are not repeated.

### Fixed

- Fixed interrupted reader tab sessions, translation refresh, and model request URL normalization.
- Removed the bilingual highlight overlay so PDF and WebView mappings no longer disagree.

<!-- release:zh -->

### 新增

- 图册支持使用解析结果中的表格数据，并提供图表导出与复制操作。
- 桌面端支持发现系统字体，显示设置可选择应用字体。
- 网站补充中英文落地页与使用指南。

### 优化

- 改进图表与完整图注的关联、裁剪和阅读器展示布局。
- 优化阅读器停靠栏、WebView 生命周期及展开交互，减少切换时闪烁。
- 优化图注翻译预览和导航栏提示，避免重复说明。

### 修复

- 修复中断的阅读器页签会话、翻译内容刷新及模型请求地址规范化问题。
- 移除双语高亮蒙版，避免 PDF 与 WebView 映射不一致。

## [0.1.5]

<!-- release:en -->

### Added

- The reader supports original, translated, and bilingual PDF reading, plus full-text translation that updates paragraph by paragraph.
- Added MinerU document parsing. It shares structured text and figure extraction results with PaddleOCR.
- Desktop builds can import papers and local PDFs from the Zotero client.
- Added export of Markdown notes, and of BibTeX and RIS citations.

### Improved

- Improved wide-screen navigation, the reader sidebar, window sizing, and desktop interaction.
- Body text and the figure gallery share a caption-translation cache, and existing translations are restored after re-parsing.
- Improved DOI, arXiv, and PubMed metadata parsing and PDF retrieval.
- Backup restore adds integrity checks and rollback after an interruption. A failed import or delete keeps the existing data.
- AI and OCR settings are managed separately, proxy configuration is unified, and the Chinese and English interface copy is filled in.

### Fixed

- Fixed upgrading old libraries, search-index consistency, and background task conflicts during restore.
- Fixed parsing and translation continuing to process results after cancellation.
- Android self-update selects an APK for the ABIs the device supports, so 32-bit devices do not download the arm64 package.

### Upgrade notes

This release ships Android ARM64 and ARMv7 packages, and desktop packages for the first time: a Windows x64 installer and a portable build, plus a macOS (Apple silicon) DMG.

The macOS package is not code-signed or notarized. On first launch, allow it in System Settings → Privacy & Security. A Linux desktop build is not included.

On first launch the database upgrades from schema 1 to 2. Keep a full backup of the previous version before installing over it. The upgraded database is not meant for rolling back to the old version.

<!-- release:zh -->

### 新增

- 阅读器支持原文、译文与双语 PDF 阅读，以及逐段更新的全文翻译。
- 支持 MinerU 文档解析，与 PaddleOCR 共用结构化正文和图表提取结果。
- 支持在桌面端从 Zotero 客户端导入文献与本地 PDF。
- 支持导出 Markdown 笔记和 BibTeX、RIS 引用。

### 优化

- 改进宽屏导航、阅读器侧栏、窗口尺寸与桌面交互。
- 正文和图册共用图注翻译缓存，重新解析后恢复已有译文。
- 改进 DOI、arXiv 和 PubMed 的元数据解析与 PDF 获取。
- 备份恢复增加完整性检查和中断回退，导入、删除失败时保留原有资料。
- AI 与 OCR 设置分开管理，统一代理配置并补充中英文界面文案。

### 修复

- 修复旧库升级、搜索索引一致性及恢复期间后台任务冲突等问题。
- 修复解析与翻译取消后仍继续处理结果的问题。
- Android 自更新按设备支持的架构选择 APK，避免 32 位设备下载 arm64 安装包。

### 升级说明

本次提供 Android ARM64 和 ARMv7 安装包，并首次提供桌面端安装包：Windows x64 安装器与免安装便携版，以及 macOS（Apple 芯片）DMG。

macOS 安装包暂未做代码签名与公证，首次打开需在「系统设置 → 隐私与安全性」中放行。Linux 桌面端本版未提供。

数据库首次启动时从 schema 1 升级到 2。建议覆盖安装前保留旧版完整备份；升级后的数据库不用于旧版回退。
