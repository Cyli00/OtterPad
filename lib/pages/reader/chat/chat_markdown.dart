import 'package:flutter/material.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../providers/reader_settings_provider.dart';
import '../widgets/md_widget/nr_markdown_config.dart';
import '../../../core/design_tokens.dart';

TextStyle chatBodyStyle(ThemeData theme) =>
    theme.textTheme.bodyMedium!.copyWith(height: 1.4);

class ChatMarkdown extends StatefulWidget {
  final String data;
  const ChatMarkdown({super.key, required this.data});

  @override
  State<ChatMarkdown> createState() => _ChatMarkdownState();
}

/// 流式回答每 80ms 刷新一次整页，已完成的消息也跟着重建；MarkdownBlock
/// 每次 build 都会重新解析全文。内容和主题没变时返回同一个子组件，
/// Flutter 会直接跳过这棵子树，只有正在生成的那条消息重新解析。
class _ChatMarkdownState extends State<ChatMarkdown> {
  Widget? _built;
  String? _data;
  ThemeData? _theme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_built == null || _data != widget.data || !identical(_theme, theme)) {
      _data = widget.data;
      _theme = theme;
      _built = _markdown(theme, widget.data);
    }
    return _built!;
  }

  Widget _markdown(ThemeData theme, String data) {
    final cs = theme.colorScheme;
    final body = chatBodyStyle(theme).copyWith(color: cs.onSurface);
    final heading = theme.textTheme.titleSmall!.copyWith(
      fontWeight: FontWeight.w600,
    );
    return MarkdownBlock(
      data: data,
      selectable: true,
      config:
          buildReaderMarkdownConfig(
            settings: const ReaderSettingsState(),
            colorScheme: cs,
          ).copy(
            configs: [
              PConfig(textStyle: body),
              H1Config(
                style: theme.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              H2Config(style: heading),
              H3Config(style: heading),
              H4Config(style: heading),
              H5Config(style: heading),
              H6Config(style: heading),
              const ListConfig(marginLeft: 24, marginBottom: 2),
              LinkConfig(
                style: body.copyWith(color: cs.primary),
                onTap: (url) {
                  final uri = Uri.tryParse(url);
                  if (uri != null && {'https', 'http'}.contains(uri.scheme)) {
                    launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              ),
              TableConfig(
                headerStyle: body.copyWith(fontWeight: FontWeight.w600),
                bodyStyle: body,
                headPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                bodyPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                border: TableBorder.all(color: cs.outlineVariant),
                wrapper: (table) => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: table,
                ),
              ),
              CodeConfig(
                style: body.copyWith(
                  fontFamily: 'monospace',
                  backgroundColor: cs.surfaceContainerHigh,
                ),
              ),
              PreConfig(
                textStyle: body.copyWith(fontFamily: 'monospace'),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
              ),
            ],
          ),
      generator: buildReaderMarkdownGenerator(
        settings: const ReaderSettingsState(),
        blockSpacing: 4,
      ),
    );
  }
}
