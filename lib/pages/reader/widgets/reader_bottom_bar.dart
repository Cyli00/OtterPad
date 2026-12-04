import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/l10n.dart';
import '../../../core/folio_look.dart';
import '../../../widgets/ai_orb.dart';
import '../../../widgets/floating_surface.dart';
import '../../../widgets/tactile_press.dart';
import '../../../services/haptics.dart';
import '../../../providers/document_translation_provider.dart';
import '../../../providers/reader_settings_provider.dart';
import 'reader_docked_pane.dart';
import 'reader_icon_button.dart';
import '../../../core/design_tokens.dart';

enum ReaderSheetType { outline, notes, theme }

class ReaderBottomBar extends StatelessWidget {
  final ReaderSettingsState readerSettings;
  final DocumentTranslationState translation;
  final ReaderSheetType? activeSheet;
  final ReaderDockPane? activeDock;
  final VoidCallback onOpenOutline;
  final VoidCallback onTranslate;
  final VoidCallback onCycleTranslationMode;
  final VoidCallback onAskAi;
  final VoidCallback onOpenNotes;
  final VoidCallback onOpenTheme;
  final bool desktop;
  final bool pdfView;
  final ValueListenable<double>? readingProgress;

  /// 下一次点击翻译按钮后的模式：由父层按「宽屏三态 / 窄屏两态」统一计算，
  /// 与 icon/tooltip 以及实际执行结果保持同源。
  final DocTranslationMode? nextTranslationMode;

  const ReaderBottomBar({
    super.key,
    required this.readerSettings,
    required this.translation,
    this.activeSheet,
    this.activeDock,
    required this.onOpenOutline,
    required this.onTranslate,
    required this.onCycleTranslationMode,
    required this.onAskAi,
    required this.onOpenNotes,
    required this.onOpenTheme,
    this.desktop = false,
    this.pdfView = false,
    this.readingProgress,
    this.nextTranslationMode,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (desktop) {
      return Align(
        alignment: Alignment.bottomCenter,
        heightFactor: 1,
        child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          child: BarSurface(
            frosted: true,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildActionRow(context, compact: true),
                  if (readingProgress != null) ...[
                    SizedBox(
                      height: 24,
                      child: VerticalDivider(
                        width: 16,
                        color: cs.outlineVariant,
                      ),
                    ),
                    ValueListenableBuilder<double>(
                      valueListenable: readingProgress!,
                      builder: (context, progress, _) => Tooltip(
                        message: context.l10n.readerReadingProgress,
                        child: Semantics(
                          label: context.l10n.readerReadingProgress,
                          value: '${(progress.clamp(0, 1) * 100).round()}%',
                          child: SizedBox(
                            width: 48,
                            child: Text(
                              '${(progress.clamp(0, 1) * 100).round()}%',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(
                                    color: cs.onSurfaceVariant,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (FolioLook.of(context).floatingBars) {
      // 悬浮底栏：一枚胶囊浮在正文上，左右与底部留出呼吸空间
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: FloatingSurface(
          frosted: true,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: SizedBox(height: 60, child: _buildActionRow(context)),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        border: Border(top: AppStroke.side(cs)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: SizedBox(height: 56, child: _buildActionRow(context)),
    );
  }

  Widget _buildActionRow(BuildContext context, {bool compact = false}) {
    final l10n = context.l10n;
    return Row(
      mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: compact
          ? MainAxisAlignment.start
          : MainAxisAlignment.spaceEvenly,
      children: [
        _bottomButton(
          icon: Symbols.menu_rounded,
          tooltip: l10n.outline,
          active:
              activeDock == ReaderDockPane.outline ||
              activeSheet == ReaderSheetType.outline,
          onTap: onOpenOutline,
        ),
        _buildTranslationBottomButton(context),
        // 问 AI 不再是普通图标：一颗会转的光球，是底栏的视觉重心
        _AskAiOrbButton(
          tooltip: l10n.askAi,
          active: activeDock == ReaderDockPane.askAi,
          onTap: onAskAi,
        ),
        _bottomButton(
          icon: Symbols.stylus_note_rounded,
          tooltip: l10n.notes,
          active:
              activeDock == ReaderDockPane.notes ||
              activeSheet == ReaderSheetType.notes,
          onTap: onOpenNotes,
        ),
        if (!pdfView || desktop)
          _bottomButton(
            icon: Symbols.palette_rounded,
            tooltip: l10n.appearance,
            active: activeSheet == ReaderSheetType.theme,
            onTap: onOpenTheme,
          ),
      ],
    );
  }

  Widget _buildTranslationBottomButton(BuildContext context) {
    final l10n = context.l10n;
    // 翻译中仍用同一个按钮，图标与 spinner 交叉切换，不整个替换。
    if (translation.status == DocTranslationStatus.loading) {
      return _bottomButton(
        icon: Symbols.translate_rounded,
        tooltip: l10n.translate,
        loading: true,
        onTap: onTranslate,
      );
    }

    if (translation.hasResult) {
      final next = nextTranslationMode ?? _nextMode(translation.mode);
      return _bottomButton(
        icon: _modeIcon(next),
        tooltip: _modeLabel(l10n, next),
        onTap: onCycleTranslationMode,
      );
    }

    return _bottomButton(
      icon: Symbols.translate_rounded,
      tooltip: translation.status == DocTranslationStatus.failed
          ? l10n.retryTranslation
          : l10n.translate,
      onTap: onTranslate,
    );
  }

  static Widget _bottomButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    bool active = false,
    bool loading = false,
  }) {
    return ReaderIconButton(
      icon: icon,
      iconSize: 24,
      tooltip: tooltip,
      active: active,
      loading: loading,
      onPressed: onTap,
    );
  }

  // 必须与 DocumentTranslationNotifier.cycleMode 的顺序一致：
  // 双语 → 译文 → 原文 → 双语
  static DocTranslationMode _nextMode(DocTranslationMode mode) =>
      switch (mode) {
        DocTranslationMode.bilingual => DocTranslationMode.translated,
        DocTranslationMode.translated => DocTranslationMode.off,
        DocTranslationMode.off => DocTranslationMode.bilingual,
      };

  static IconData _modeIcon(DocTranslationMode mode) => switch (mode) {
    DocTranslationMode.bilingual => Symbols.text_compare_rounded,
    DocTranslationMode.off => Symbols.raw_on_rounded,
    DocTranslationMode.translated => Symbols.language_rounded,
  };

  static String _modeLabel(AppLocalizations l10n, DocTranslationMode mode) =>
      switch (mode) {
        DocTranslationMode.bilingual => l10n.bilingual,
        DocTranslationMode.off => l10n.original,
        DocTranslationMode.translated => l10n.translated,
      };
}

class _AskAiOrbButton extends StatelessWidget {
  const _AskAiOrbButton({
    required this.tooltip,
    required this.active,
    required this.onTap,
  });

  final String tooltip;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        selected: active,
        label: tooltip,
        excludeSemantics: true,
        child: TactilePress(
          onTap: () {
            Haptics.soft();
            onTap();
          },
          baseColor: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: SizedBox(
            width: 52,
            height: 48,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: active ? cs.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: AiOrb(
                  size: 30,
                  thinking: active,
                  icon: Symbols.auto_awesome_rounded,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
