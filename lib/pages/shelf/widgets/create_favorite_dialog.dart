import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:motor/motor.dart';

import '../../../core/animation_constants.dart';
import '../../../core/l10n.dart';
import '../../../services/haptics.dart';
import '../../../widgets/app_dialog.dart';
import '../../../widgets/rule_icon_button.dart';
import '../../../widgets/tactile_press.dart';
import '../../../core/design_tokens.dart';

// 常用 emoji 列表，按类别分组
const List<String> _emojis = [
  // 书籍与学习
  '\u{1F4DA}', '\u{1F4D6}', '\u{1F4D8}', '\u{1F4D5}', '\u{1F4D7}', '\u{1F4D9}',
  '\u{1F4D3}', '\u{1F4DD}', '\u{270F}\u{FE0F}', '\u{1F58A}\u{FE0F}',
  '\u{1F393}', '\u{1F3EB}',
  // 科学与工具
  '\u{1F52C}',
  '\u{1F52D}',
  '\u{1F9EA}',
  '\u{1F4BB}',
  '\u{2699}\u{FE0F}',
  '\u{1F4CE}',
  '\u{1F4C1}', '\u{1F4C2}', '\u{1F5C2}\u{FE0F}', '\u{1F4CB}',
  '\u{1F4CA}', '\u{1F4C8}',
  // 自然与灵感
  '\u{2B50}',
  '\u{1F31F}',
  '\u{1F525}',
  '\u{1F4A1}',
  '\u{2764}\u{FE0F}',
  '\u{1F308}',
  '\u{1F33F}', '\u{1F33B}', '\u{1F340}', '\u{1F30D}',
  '\u{2600}\u{FE0F}', '\u{1F319}',
  // 标记与符号
  '\u{1F3AF}', '\u{1F680}', '\u{1F48E}', '\u{1F3C6}', '\u{1F381}', '\u{1F9E9}',
  '\u{2705}', '\u{1F4CC}', '\u{1F516}', '\u{1F3F7}\u{FE0F}',
  '\u{1F4AC}', '\u{1F4AD}',
];

/// 创建或编辑收藏夹的对话框。
///
/// 返回一个 Map，包含 'emoji' 和 'name' 字段；用户取消则返回 null。
/// [documentCount] 只用于预览，让预览与收藏夹卡片上的样子一致。
Future<Map<String, String>?> showCreateFavoriteDialog(
  BuildContext context, {
  String? initialEmoji,
  String? initialName,
  int documentCount = 0,
}) {
  return showAppDialog<Map<String, String>>(
    context: context,
    barrierLabel: context.l10n.close,
    builder: (_) => _CreateFavoriteContent(
      initialEmoji: initialEmoji,
      initialName: initialName,
      documentCount: documentCount,
    ),
  );
}

class _CreateFavoriteContent extends StatefulWidget {
  final String? initialEmoji;
  final String? initialName;
  final int documentCount;

  const _CreateFavoriteContent({
    this.initialEmoji,
    this.initialName,
    required this.documentCount,
  });

  @override
  State<_CreateFavoriteContent> createState() => _CreateFavoriteContentState();
}

class _CreateFavoriteContentState extends State<_CreateFavoriteContent> {
  late String _selectedEmoji;
  late final TextEditingController _nameController;
  final _focusNode = FocusNode();

  bool get _isEditing => widget.initialName != null;

  @override
  void initState() {
    super.initState();
    _selectedEmoji = widget.initialEmoji ?? _emojis[0];
    _nameController = TextEditingController(text: widget.initialName ?? '');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onConfirm() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    Navigator.of(context).pop({'emoji': _selectedEmoji, 'name': name});
  }

  void _select(String emoji) => setState(() => _selectedEmoji = emoji);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    // 窄屏单列：预览、名称、图标自上而下，全部占满宽度；
    // 宽屏两列：左边图标，右边预览与名称。
    final compact = size.width < 600;
    final width = compact
        ? size.width - AppSpace.x4 * 2
        : (size.width * 0.85).clamp(320.0, 480.0);

    final nameField = TextField(
      controller: _nameController,
      focusNode: _focusNode,
      onChanged: (_) => setState(() {}),
      onSubmitted: (_) => _onConfirm(),
      maxLength: 20,
      decoration: InputDecoration(
        hintText: context.l10n.enterFavoriteName,
        counterText: '',
      ),
    );
    final preview = _FavoritePreview(
      emoji: _selectedEmoji,
      name: _nameController.text.trim(),
      documentCount: widget.documentCount,
    );
    final grid = _EmojiGrid(selected: _selectedEmoji, onSelect: _select);

    final body = compact
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              preview,
              const SizedBox(height: AppSpace.x5),
              _Label(context.l10n.favoriteName),
              nameField,
              const SizedBox(height: AppSpace.x5),
              _Label(context.l10n.selectIcon),
              Flexible(child: grid),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 188,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Label(context.l10n.selectIcon),
                    Flexible(child: grid),
                  ],
                ),
              ),
              const SizedBox(width: AppSpace.x5),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Label(context.l10n.favoriteName),
                    nameField,
                    const SizedBox(height: AppSpace.x4),
                    preview,
                  ],
                ),
              ),
            ],
          );

    // 可用高度跟着键盘走：showAppDialog 已把键盘高度让出来
    return LayoutBuilder(
      builder: (context, constraints) => _frame(
        context,
        width: width,
        maxHeight: compact
            ? constraints.maxHeight -
                  MediaQuery.paddingOf(context).vertical -
                  AppSpace.x4 * 2
            : 440.0,
        compact: compact,
        body: body,
      ),
    );
  }

  Widget _frame(
    BuildContext context, {
    required double width,
    required double maxHeight,
    required bool compact,
    required Widget body,
  }) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: Container(
        width: width,
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: BoxDecoration(
          color: cs.surfaceContainerLowest,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppStroke.rule(cs)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 标题栏
            Padding(
              padding: EdgeInsets.fromLTRB(
                compact ? AppSpace.x5 : AppSpace.x6,
                compact ? AppSpace.x4 : AppSpace.x6,
                compact ? AppSpace.x4 : AppSpace.x6,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _isEditing
                          ? context.l10n.editFavorite
                          : context.l10n.createFavorite,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: cs.onSurface),
                    ),
                  ),
                  RuleIconButton(
                    icon: Symbols.close_rounded,
                    tooltip: context.l10n.close,
                    onPressed: () {
                      Haptics.soft();
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpace.x4),
            Flexible(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? AppSpace.x5 : AppSpace.x6,
                ),
                child: body,
              ),
            ),
            // 底部按钮
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpace.x6,
                AppSpace.x3,
                AppSpace.x4,
                compact ? AppSpace.x3 : AppSpace.x5,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Haptics.soft();
                      Navigator.of(context).pop();
                    },
                    child: Text(context.l10n.cancel),
                  ),
                  const SizedBox(width: AppSpace.x2),
                  TextButton(
                    onPressed: _nameController.text.trim().isEmpty
                        ? null
                        : () {
                            Haptics.soft();
                            _onConfirm();
                          },
                    child: Text(
                      _isEditing ? context.l10n.save : context.l10n.create,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpace.x2),
    child: Text(eyebrowText(text), style: AppType.eyebrow(context)),
  );
}

/// 预览：与收藏夹卡片的抬头一致——名称一行，下面是图标与篇数。
class _FavoritePreview extends StatelessWidget {
  const _FavoritePreview({
    required this.emoji,
    required this.name,
    required this.documentCount,
  });

  final String emoji;
  final String name;
  final int documentCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.x4,
        vertical: AppSpace.x3,
      ),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppStroke.rule(cs)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name.isEmpty ? context.l10n.unnamed : name,
            style: theme.textTheme.titleLarge?.copyWith(
              color: name.isEmpty
                  ? cs.onSurfaceVariant.withAlpha(128)
                  : cs.onSurface,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpace.x1),
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 15, height: 1.0)),
              const SizedBox(width: AppSpace.x2),
              Text(
                context.l10n.favoriteDocumentCount(documentCount),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                  fontFeatures: AppType.tabular,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 图标网格：按可用宽度排列，格子固定 44，放不下时在框内滚动。
class _EmojiGrid extends StatelessWidget {
  const _EmojiGrid({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.fromBorderSide(AppStroke.side(cs)),
        borderRadius: AppRadius.mdAll,
      ),
      child: ClipRSuperellipse(
        borderRadius: AppRadius.mdAll,
        child: GridView.builder(
          padding: const EdgeInsets.all(AppSpace.x2),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 44,
            mainAxisSpacing: AppSpace.x1,
            crossAxisSpacing: AppSpace.x1,
          ),
          itemCount: _emojis.length,
          itemBuilder: (context, index) {
            final emoji = _emojis[index];
            final isSelected = emoji == selected;
            return AnimatedContainer(
              duration: kAnim,
              curve: kAnimCurve,
              decoration: ShapeDecoration(
                color: isSelected ? cs.primaryContainer : Colors.transparent,
                shape: AppShape.sm(),
              ),
              clipBehavior: Clip.antiAlias,
              child: TactilePress(
                baseColor: Colors.transparent,
                onTap: () => onSelect(emoji),
                child: Center(
                  child: SingleMotionBuilder(
                    motion: kMotionSpatialFast,
                    value: isSelected ? 1.0 : 0.0,
                    builder: (context, t, child) =>
                        Transform.scale(scale: 1 + 0.15 * t, child: child),
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 22, height: 1.0),
                      strutStyle: const StrutStyle(
                        forceStrutHeight: true,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
