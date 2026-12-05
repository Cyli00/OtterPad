# README 宣传视频

`otterpad-promo.mp4`（1920×1080，30 fps，25 秒，H.264，AAC 音效）与 `otterpad-promo.webp`（960 宽，12 fps 动图）为同一条片子，2026-12-05 制作，替代 README「界面预览 / Screenshots」一节原先的截图表格。GitHub README 里提交进仓库的 mp4 不会内联播放，所以正文放 webp 动图，点击打开 mp4。动图本身带不了声音，音效只在 mp4 里。

## 镜头

| 时间 | 内容 |
| --- | --- |
| 0–4.3 s | 手机宽度（390×880）打开文献，静止后滚动到「2 Results」 |
| 4.3–6.7 s | 点底栏翻译按钮，切到双语对照，停留 |
| 6.7–9.9 s | 同一窗口从 390 宽拉到 1440×900，正文随宽度重排（24 步真实窗口尺寸） |
| 9.9–19.1 s | 桌面端点 Ask AI 打开侧栏，输入问题并流式作答 |
| 19.1–21.3 s | 回到文献库 |
| 21.3–25 s | 收到应用图标与名称 |

## 素材来源

- 全部画面来自 v0.2.3（`c7d8800`）的 Linux 桌面调试构建，在 Xvfb 中用仓库自带的 flutter-drive 技能驱动并截图（2×），只裁掉了自绘标题栏。手机画面是把同一桌面窗口设为 390×880 得到的手机布局，不是手机真机截图。
- 文献是为演示生成的虚构论文（作者、期刊、数据均为虚构），不涉及真实出版物。
- 版面识别、翻译和 AI 回答由本地替身服务返回预先写好的内容，采集时没有请求 PaddleOCR 或任何大模型服务；AI 回答的文字是脚本内容，不代表模型实际输出。
- 采集环境不含个人配置、密钥或通知。
- 合成参照 onetake 技能的方法（节拍、停顿、元素承接、跟拍镜头、快门运动模糊），用 Python（NumPy / OpenCV）逐帧合成后由 ffmpeg 编码。

## 音效

10 个录制音效全部来自 [SFX Kit by Wyzowl](https://github.com/wyzowl/sfx-kit)（CC0 1.0，可商用、可再分发、不要求署名），取自 npm 包 `@fastmotion/sfx` 0.4.0 中的同版本副本（上游 1.0.0，提交 `92780e7`）。风格参考卡牌游戏的界面音效：只用短促、干脆的卡片落桌、按键、气泡和马林巴单音，不用呼呼声、滑动和刮擦声；没有配乐，大部分时间留白：

| 时间 | 画面 | 音效 |
| --- | --- | --- |
| 1.5 s | 手指开始滚动 | `foley-card-touch` |
| 4.3 s | 点翻译按钮 / 译文出现 | `click-button-firm` + `foley-card-touch`、`pop-medium-in` |
| 7.4–9.2 s | 窗口拉宽 | `foley-card-touch` ×4，音高逐级升高 |
| 9.9 s | 窗口落定 | `data-number-land` |
| 10.6 s | 点 Ask AI，侧栏出现 | `click-button-firm`、`pop-small-in` |
| 11.7–12.6 s | 输入问题 | `keyboard-letter-soft` ×6，轻微变调 |
| 12.9 s | 点发送 | `click-button-firm`、`pop-medium-in` |
| 13.9 / 14.9 / 16.5 s | 每个回答要点出现 | `tone-step-1` → `tone-step-2` → `tone-step-3`，逐级升高 |
| 19.5 s | 拉回文献库 | `foley-card-touch` ×2，像发两张牌 |
| 22.2 s | 窗口收成图标 | `data-number-land` + `tone-step-5`、`foley-card-touch` |

混音：按音效库自带的响度数据定电平，共用一个短混响房间，整体约 −22 LUFS，峰值 −3.9 dBFS。

更新时请保持 README 中英文两处引用一致；`docs/screenshots/` 下的截图仍供官网预览图使用，未删除。
