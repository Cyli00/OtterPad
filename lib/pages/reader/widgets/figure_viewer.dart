import 'dart:convert';
import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide Table;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:gal/gal.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:path/path.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../../../core/animation_constants.dart';
import '../../../core/design_tokens.dart';
import '../../../core/l10n.dart';
import '../../../core/otter_error_text.dart';
import '../../../services/haptics.dart';
import '../../../services/snackbar_service.dart';
import '../../../src/rust/api/document.dart';
import '../../../src/rust/document/table.dart';
import '../../../utils/desktop.dart';
import '../../../widgets/app_context_menu.dart';

/// 图表查看器中的一项：位图路径、题注与已有的题注译文、OCR 给出的表格数据。
class FigureView {
  const FigureView({
    required this.path,
    required this.caption,
    this.translation,
    this.tables = const [],
    this.translate,
  });

  final String path;
  final String caption;
  final String? translation;

  /// 为空时没有数据层与表格导出。
  final List<Table> tables;

  /// 按需翻译题注：返回译文，未配置模型时返回 null，失败抛出。为 null 时不提供翻译。
  final Future<String?> Function()? translate;
}

/// 打开查看器的入口位置；同一路由里阅读正文与大纲可能同时显示同一张图，
/// Hero 标签按入口区分，关闭时飞回点开它的那一处。
enum FigureHeroSource { reader, outline }

String figureHeroTag(FigureHeroSource source, String path) =>
    'figure:${source.name}:$path';

/// 全屏查看图表：左右翻页、双击/双指/滚轮缩放、下滑或 Esc 关闭；
/// 右键、长按或「更多」打开图片与表格数据的复制、保存、分享和导出。
Future<void> showFigureViewer(
  BuildContext context,
  List<FigureView> figures, {
  int initialIndex = 0,
  FigureHeroSource? heroSource,
  void Function(FigureView figure)? onAskAi,
}) {
  if (figures.isEmpty) return Future.value();
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: kAnimSlow,
      reverseTransitionDuration: kAnim,
      pageBuilder: (_, _, _) => _FigureViewer(
        figures: figures,
        initialIndex: initialIndex.clamp(0, figures.length - 1),
        heroSource: heroSource,
        onAskAi: onAskAi,
      ),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

enum _Action {
  data,
  fit,
  copy,
  share,
  save,
  caption,
  copyTsv,
  copyMarkdown,
  exportHtml,
  exportTsv,
  exportMarkdown,
}

class _FigureViewer extends ConsumerStatefulWidget {
  const _FigureViewer({
    required this.figures,
    required this.initialIndex,
    this.heroSource,
    this.onAskAi,
  });

  final List<FigureView> figures;
  final int initialIndex;
  final FigureHeroSource? heroSource;
  final void Function(FigureView figure)? onAskAi;

  @override
  ConsumerState<_FigureViewer> createState() => _FigureViewerState();
}

class _FigureViewerState extends ConsumerState<_FigureViewer>
    with SingleTickerProviderStateMixin {
  late final _pages = ExtendedPageController(initialPage: widget.initialIndex);
  late final _zoom = AnimationController(vsync: this, duration: kAnim);
  late int _index = widget.initialIndex;
  Animation<double>? _zoomAnimation;
  VoidCallback? _zoomListener;

  /// 放大后禁止翻页和下滑关闭，拖动只用于平移。
  bool _zoomed = false;

  /// 换 key 让图片手势回到初始缩放。
  int _imageRevision = 0;
  bool _showTranslation = false;
  bool _showData = false;
  bool _busy = false;

  /// 本次打开后译出的题注，按序号。
  final _translated = <int, String>{};
  final _translating = <int>{};
  final _tableHtml = <int, Future<String>>{};

  bool get _isGallery => widget.figures.length > 1;
  FigureView get _figure => widget.figures[_index];

  String? _translationOf(int index) =>
      _translated[index] ?? widget.figures[index].translation;

  @override
  void dispose() {
    _zoom.dispose();
    _pages.dispose();
    super.dispose();
  }

  void _close() {
    Haptics.soft();
    Navigator.of(context).maybePop();
  }

  void _turn(int delta) {
    final index = _index + delta;
    if (index < 0 || index >= widget.figures.length) return;
    _pages.animateToPage(index, duration: kAnimSlow, curve: kAnimCurve);
  }

  void _onDoubleTap(ExtendedImageGestureState state) {
    final position = state.pointerDownPosition;
    final current = state.gestureDetails?.totalScale ?? 1.0;
    if (position == null) return;
    final target = (current - 1.0).abs() > 0.1 ? 1.0 : 2.5;
    if (_zoomListener case final listener?) {
      _zoomAnimation?.removeListener(listener);
    }
    _zoom
      ..stop()
      ..reset();
    final animation = _zoom.drive(
      Tween(begin: current, end: target).chain(CurveTween(curve: kAnimCurve)),
    );
    void listener() => state.handleDoubleTap(
      scale: animation.value,
      doubleTapPosition: position,
    );
    _zoomAnimation = animation..addListener(listener);
    _zoomListener = listener;
    _zoom.forward();
  }

  void _onGesture(GestureDetails? details) {
    final zoomed = (details?.totalScale ?? 1.0) > 1.01;
    if (zoomed != _zoomed) setState(() => _zoomed = zoomed);
  }

  // ── 菜单与操作 ──

  void _showResult(String message, {bool error = false}) {
    ref
        .read(snackBarServiceProvider)
        .showResult(
          message: message,
          tone: error ? SnackTone.error : SnackTone.info,
        );
  }

  Future<void> _openMenu(Offset position) async {
    if (_busy) return;
    final l10n = context.l10n;
    final figure = _figure;
    final hasTables = figure.tables.isNotEmpty;
    final value = await showAppContextMenu<_Action>(
      context: context,
      globalPosition: position,
      items: [
        if (hasTables)
          AppContextMenuItem(
            value: _Action.data,
            label: _showData ? l10n.original : l10n.figureDataLayer,
            icon: _showData
                ? Symbols.image_rounded
                : Symbols.table_view_rounded,
          ),
        if (!_showData)
          AppContextMenuItem(
            value: _Action.fit,
            label: l10n.figureFitImage,
            icon: Symbols.fit_screen_rounded,
          ),
        // Android 写剪贴板图片需要应用声明 FileProvider，这里只在桌面端提供。
        if (isDesktopOs && !Platform.isLinux)
          AppContextMenuItem(
            value: _Action.copy,
            label: l10n.copyImage,
            icon: Symbols.content_copy_rounded,
          ),
        if (!isDesktopOs)
          AppContextMenuItem(
            value: _Action.share,
            label: l10n.shareImage,
            icon: Symbols.share_rounded,
          ),
        AppContextMenuItem(
          value: _Action.save,
          label: l10n.saveImage,
          icon: Symbols.download_rounded,
        ),
        if (figure.caption.trim().isNotEmpty)
          AppContextMenuItem(
            value: _Action.caption,
            label: l10n.figureCopyCaption,
            icon: Symbols.title_rounded,
          ),
        if (hasTables) ...[
          AppContextMenuItem(
            value: _Action.copyTsv,
            label: l10n.tableCopyTsv,
            icon: Symbols.table_view_rounded,
          ),
          AppContextMenuItem(
            value: _Action.copyMarkdown,
            label: l10n.tableCopyMarkdown,
            icon: Symbols.content_copy_rounded,
          ),
          AppContextMenuItem(
            value: _Action.exportHtml,
            label: l10n.figureExportHtml,
            icon: Symbols.download_rounded,
          ),
          AppContextMenuItem(
            value: _Action.exportTsv,
            label: l10n.figureExportTsv,
            icon: Symbols.download_rounded,
          ),
          AppContextMenuItem(
            value: _Action.exportMarkdown,
            label: l10n.figureExportMarkdown,
            icon: Symbols.download_rounded,
          ),
        ],
      ],
    );
    if (value == null || !mounted) return;
    Haptics.soft();
    setState(() => _busy = true);
    try {
      await _perform(value, figure);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _perform(_Action action, FigureView figure) async {
    switch (action) {
      case _Action.data:
        setState(() => _showData = !_showData);
      case _Action.fit:
        _zoom.stop();
        setState(() {
          _imageRevision++;
          _zoomed = false;
        });
      case _Action.copy:
        await _copyImage(figure);
      case _Action.share:
        await _shareImage(figure);
      case _Action.save:
        await _saveImage(figure);
      case _Action.caption:
        await _copyText(figure.caption);
      case _Action.copyTsv:
        await _copyText(await _tableText(figure, TableFormat.tsv));
      case _Action.copyMarkdown:
        await _copyText(await _tableText(figure, TableFormat.markdown));
      case _Action.exportHtml:
        await _exportTable(figure, TableFormat.html, 'html', 'text/html');
      case _Action.exportTsv:
        await _exportTable(
          figure,
          TableFormat.tsv,
          'tsv',
          'text/tab-separated-values',
        );
      case _Action.exportMarkdown:
        await _exportTable(figure, TableFormat.markdown, 'md', 'text/markdown');
    }
  }

  /// 导出文件带题注（Markdown 以题注开头，HTML 为完整文档）；复制只含表格。
  Future<String> _tableText(
    FigureView figure,
    TableFormat format, {
    bool withCaption = false,
  }) => exportTables(
    tables: figure.tables,
    caption: withCaption ? figure.caption : null,
    format: format,
  );

  Future<void> _copyText(String text) async {
    if (text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) _showResult(context.l10n.copiedToClipboard);
  }

  Future<bool> _exists(FigureView figure) async {
    if (await File(figure.path).exists()) return true;
    if (mounted) _showResult(context.l10n.imageNotFound, error: true);
    return false;
  }

  Rect? _shareOrigin() {
    final box = context.findRenderObject() as RenderBox?;
    return box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _copyImage(FigureView figure) async {
    if (!await _exists(figure)) return;
    try {
      await Pasteboard.writeImage(await File(figure.path).readAsBytes());
      if (mounted) _showResult(context.l10n.copiedToClipboard);
    } catch (e) {
      if (mounted) _showResult(context.l10n.copyFailed('$e'), error: true);
    }
  }

  Future<void> _shareImage(FigureView figure) async {
    if (!await _exists(figure) || !mounted) return;
    try {
      await Share.shareXFiles(
        [XFile(figure.path)],
        subject: p.basename(figure.path),
        sharePositionOrigin: _shareOrigin(),
      );
    } catch (e) {
      if (mounted) _showResult(context.l10n.shareFailed('$e'), error: true);
    }
  }

  Future<void> _saveImage(FigureView figure) async {
    if (!await _exists(figure) || !mounted) return;
    final l10n = context.l10n;
    try {
      if (isDesktopOs) {
        final target = await FilePicker.platform.saveFile(
          dialogTitle: l10n.saveImageTitle,
          fileName: p.basename(figure.path),
          type: FileType.image,
          lockParentWindow: true,
        );
        if (target == null || p.equals(target, figure.path)) return;
        await File(figure.path).copy(target);
        if (mounted) _showResult(l10n.savedToPath(target));
        return;
      }
      if (!await Gal.hasPermission() && !await Gal.requestPermission()) {
        if (mounted) _showResult(l10n.galleryAccessDenied, error: true);
        return;
      }
      await Gal.putImage(figure.path);
      if (mounted) _showResult(l10n.savedToGallery);
    } on GalException catch (e) {
      if (!mounted) return;
      _showResult(
        e.type == GalExceptionType.permissionDenied
            ? l10n.galleryAccessDenied
            : l10n.saveFailed(e.type.message),
        error: true,
      );
    } catch (e) {
      if (mounted) _showResult(l10n.saveFailed('$e'), error: true);
    }
  }

  Future<void> _exportTable(
    FigureView figure,
    TableFormat format,
    String extension,
    String mimeType,
  ) async {
    final l10n = context.l10n;
    final name = '${p.basenameWithoutExtension(figure.path)}.$extension';
    try {
      final bytes = utf8.encode(
        await _tableText(figure, format, withCaption: true),
      );
      if (isDesktopOs) {
        final target = await FilePicker.platform.saveFile(
          dialogTitle: l10n.figureExport,
          fileName: name,
          type: FileType.custom,
          allowedExtensions: [extension],
          lockParentWindow: true,
        );
        if (target == null) return;
        await File(target).writeAsBytes(bytes, flush: true);
        if (mounted) _showResult(l10n.savedToPath(target));
      } else {
        if (!mounted) return;
        await Share.shareXFiles(
          [XFile.fromData(bytes, name: name, mimeType: mimeType)],
          fileNameOverrides: [name],
          sharePositionOrigin: _shareOrigin(),
        );
      }
    } catch (e) {
      if (mounted) {
        _showResult(l10n.exportFailed(errorText(l10n, e)), error: true);
      }
    }
  }

  Future<void> _toggleTranslation() async {
    final index = _index;
    if (_translationOf(index)?.trim().isNotEmpty ?? false) {
      setState(() => _showTranslation = !_showTranslation);
      return;
    }
    final translate = widget.figures[index].translate;
    if (translate == null || !_translating.add(index)) return;
    setState(() {});
    try {
      final text = await translate();
      if (!mounted || text == null || text.trim().isEmpty) return;
      setState(() {
        _translated[index] = text;
        if (index == _index) _showTranslation = true;
      });
    } catch (e) {
      if (!mounted) return;
      final l10n = context.l10n;
      _showResult(l10n.translationFailed(errorText(l10n, e)), error: true);
    } finally {
      _translating.remove(index);
      if (mounted) setState(() {});
    }
  }

  // ── 界面 ──

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _close,
        if (!_showData) ...{
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _turn(-1),
          const SingleActivator(LogicalKeyboardKey.arrowRight): () => _turn(1),
        },
      },
      child: Focus(
        autofocus: true,
        child: ExtendedImageSlidePage(
          slideAxis: SlideAxis.vertical,
          slideType: SlideType.onlyImage,
          slidePageBackgroundHandler: (offset, size) => Colors.transparent,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(
              children: [
                const Positioned.fill(
                  child: ColoredBox(color: Color(0x66000000)),
                ),
                SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      _topBar(),
                      Expanded(child: _pageView()),
                      _caption(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    final figure = _figure;
    final onAskAi = widget.onAskAi;
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          const SizedBox(width: 48),
          Expanded(
            child: _isGallery
                ? Center(
                    child: Text(
                      '${_index + 1} / ${widget.figures.length}',
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(color: Colors.white70),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          if (figure.tables.isNotEmpty)
            IconButton(
              tooltip: _showData
                  ? context.l10n.original
                  : context.l10n.figureDataLayer,
              color: Colors.white70,
              isSelected: _showData,
              icon: const Icon(Symbols.table_view_rounded),
              selectedIcon: const Icon(Symbols.image_rounded),
              onPressed: () {
                Haptics.soft();
                setState(() => _showData = !_showData);
              },
            ),
          if (onAskAi != null)
            IconButton(
              tooltip: context.l10n.askAi,
              color: Colors.white70,
              icon: const Icon(Symbols.auto_awesome_rounded, fill: 1),
              onPressed: () {
                Haptics.soft();
                Navigator.of(context).pop();
                onAskAi(figure);
              },
            ),
          Builder(
            builder: (context) => IconButton(
              tooltip: context.l10n.more,
              color: Colors.white70,
              icon: const Icon(Symbols.more_horiz_rounded),
              onPressed: () {
                final box = context.findRenderObject()! as RenderBox;
                _openMenu(box.localToGlobal(box.size.bottomLeft(Offset.zero)));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: IconButton(
              tooltip: context.l10n.closeImage,
              color: Colors.white70,
              icon: const Icon(Symbols.close_rounded, fill: 1),
              onPressed: _close,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pageView() {
    return Stack(
      children: [
        ExtendedImageGesturePageView.builder(
          controller: _pages,
          itemCount: widget.figures.length,
          canScrollPage: (details) =>
              !_showData && !_zoomed && (details?.totalScale ?? 1.0) <= 1.01,
          onPageChanged: (i) {
            _zoom.stop();
            setState(() {
              _index = i;
              _zoomed = false;
              _showTranslation = false;
              _showData = false;
            });
          },
          itemBuilder: (_, i) => _image(widget.figures[i]),
        ),
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !_showData,
            child: AnimatedSwitcher(
              duration: kAnimFast,
              switchInCurve: kAnimCurve,
              switchOutCurve: kAnimCurveReverse,
              child: _showData && _figure.tables.isNotEmpty
                  ? _dataLayer(_index)
                  : const SizedBox.shrink(),
            ),
          ),
        ),
        if (_isGallery && !_showData && _index > 0) _arrow(left: true),
        if (_isGallery && !_showData && _index < widget.figures.length - 1)
          _arrow(left: false),
      ],
    );
  }

  /// 原图上方的表格数据层：HTML 片段由 Rust 按合并单元格生成，只做本地渲染。
  Widget _dataLayer(int index) {
    final figure = widget.figures[index];
    final html = _tableHtml[index] ??= _tableText(figure, TableFormat.html);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final border = cs.outlineVariant.toARGB32() & 0xffffff;
    final columns = figure.tables
        .expand((t) => t.rows)
        .map((row) => row.fold(0, (sum, c) => sum + c.colSpan))
        .fold(1, (a, b) => a > b ? a : b);
    return Padding(
      key: ValueKey('data:$index'),
      padding: EdgeInsets.symmetric(
        horizontal: _isGallery ? AppSpace.x12 : AppSpace.x3,
        vertical: AppSpace.x2,
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onSecondaryTapDown: (d) => _openMenu(d.globalPosition),
        onLongPressStart: isDesktopOs
            ? null
            : (d) {
                Haptics.medium();
                _openMenu(d.globalPosition);
              },
        child: Material(
          color: cs.surface.withValues(alpha: .96),
          shape: AppShape.of(AppRadius.md),
          clipBehavior: Clip.antiAlias,
          child: FutureBuilder<String>(
            future: html,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text(context.l10n.figureDataLoadFailed));
              }
              final data = snapshot.data;
              if (data == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return LayoutBuilder(
                builder: (context, box) => SelectionArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpace.x4),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: (box.maxWidth - AppSpace.x4 * 2).clamp(
                          columns * 96.0,
                          double.infinity,
                        ),
                        child: HtmlWidget(
                          data,
                          textStyle: theme.textTheme.bodyMedium,
                          customStylesBuilder: (element) => switch (element
                              .localName) {
                            'table' => {
                              'border-collapse': 'collapse',
                              'width': '100%',
                              'margin-bottom': '16px',
                            },
                            'td' || 'th' => {
                              'border':
                                  '1px solid #${border.toRadixString(16).padLeft(6, '0')}',
                              'padding': '8px',
                            },
                            _ => null,
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _image(FigureView figure) {
    final source = widget.heroSource;
    // 外层只接右键与长按，平移、缩放和双击仍交给图片自己的手势。
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onSecondaryTapDown: (d) => _openMenu(d.globalPosition),
      onLongPressStart: isDesktopOs
          ? null
          : (d) {
              Haptics.medium();
              _openMenu(d.globalPosition);
            },
      child: ExtendedImage.file(
        File(figure.path),
        key: ValueKey('${figure.path}:$_imageRevision'),
        fit: BoxFit.contain,
        mode: ExtendedImageMode.gesture,
        enableSlideOutPage: !_zoomed && !_showData,
        heroBuilderForSlidingPage: source == null
            ? null
            : (child) =>
                  Hero(tag: figureHeroTag(source, figure.path), child: child),
        initGestureConfigHandler: (_) => GestureConfig(
          minScale: 0.9,
          animationMinScale: 0.7,
          maxScale: 5.0,
          animationMaxScale: 5.5,
          inertialSpeed: 500.0,
          inPageView: _isGallery && !_zoomed,
          gestureDetailsIsChanged: _onGesture,
        ),
        onDoubleTap: _onDoubleTap,
        loadStateChanged: (state) =>
            state.extendedImageLoadState == LoadState.failed
            ? Center(
                child: Text(
                  context.l10n.imageNotFound,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              )
            : null,
      ),
    );
  }

  Widget _arrow({required bool left}) {
    return Positioned(
      left: left ? 8 : null,
      right: left ? null : 8,
      top: 0,
      bottom: 0,
      child: Center(
        child: IconButton.filledTonal(
          tooltip: left ? context.l10n.figurePrevious : context.l10n.figureNext,
          icon: Icon(
            left ? Symbols.chevron_left_rounded : Symbols.chevron_right_rounded,
          ),
          onPressed: () {
            Haptics.soft();
            _turn(left ? -1 : 1);
          },
        ),
      ),
    );
  }

  Widget _caption() {
    final figure = _figure;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final translation = _translationOf(_index);
    final hasTranslation = translation?.trim().isNotEmpty ?? false;
    final text = _showTranslation && hasTranslation
        ? translation!
        : figure.caption;
    if (text.trim().isEmpty) return SizedBox(height: bottom + 8);
    final canTranslate = hasTranslation || figure.translate != null;
    final loading = _translating.contains(_index);
    final maxHeight = MediaQuery.sizeOf(context).height / 4;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: const BoxDecoration(
        color: Color(0xFF1C1C1E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      padding: EdgeInsets.fromLTRB(20, 16, 16, bottom + 16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SelectionArea(
                child: SingleChildScrollView(
                  child: AnimatedSwitcher(
                    duration: kAnimFast,
                    child: Text(
                      text,
                      key: ValueKey(text),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (canTranslate) ...[
              const SizedBox(width: 12),
              IconButton(
                tooltip: !hasTranslation
                    ? context.l10n.translateText
                    : _showTranslation
                    ? context.l10n.showOriginal
                    : context.l10n.showTranslation,
                icon: loading
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white60,
                        ),
                      )
                    : Icon(
                        _showTranslation && hasTranslation
                            ? Symbols.title_rounded
                            : Symbols.translate_rounded,
                        size: 18,
                        fill: 1,
                      ),
                style: IconButton.styleFrom(
                  backgroundColor: _showTranslation && hasTranslation
                      ? Colors.white24
                      : Colors.white10,
                  foregroundColor: Colors.white60,
                  fixedSize: const Size.square(36),
                  minimumSize: const Size.square(36),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                ),
                onPressed: loading
                    ? null
                    : () {
                        Haptics.soft();
                        _toggleTranslation();
                      },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
