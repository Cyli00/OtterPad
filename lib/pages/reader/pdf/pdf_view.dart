import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:material_symbols_icons/symbols.dart';

import '../../../core/animation_constants.dart';
import '../../../core/app_logger.dart';
import '../../../core/l10n.dart';
import '../../../core/rust_backend.dart';
import '../../../data/models/book/highlight.dart';
import '../../../services/haptics.dart';
import '../../../src/rust/document.dart';
import '../../../src/rust/pdf.dart';
import '../../../src/rust/pdf/geometry.dart' as geo;
import '../../reader2/reader_controller.dart';
import '../widgets/selection_toolbar.dart';
import 'pdf_annotations.dart';
import 'pdf_controller.dart';
import 'pdf_page.dart';
import 'pdf_selection.dart';

const _padding = 8.0;
const _minZoom = 1.0;
const _maxZoom = 6.0;

/// 基于 Rust 分块渲染的 PDF 视图：纵向连续滚动，按窗口宽度适配，
/// Ctrl/⌘+滚轮、触控板与双指捏合缩放，放大后可横向滚动；
/// 鼠标拖选或长按拖选文字，Ctrl/⌘+C 复制。有文档模型时选区对上块原文即弹出
/// 标注菜单（高亮、笔记、翻译、问 AI），页面上画出标注，点中标注可编辑；
/// 对不上块原文的选区只给复制按钮。[sideBySide] 时每页右侧并排一份叠加译文的副本。
class RustPdfView extends StatefulWidget {
  const RustPdfView({
    super.key,
    required this.documentId,
    required this.controller,
    required this.initialProgress,
    required this.onPageChanged,
    required this.matchColor,
    required this.activeMatchColor,
    required this.selectionColor,
    required this.onCopy,
    required this.errorBuilder,
    this.pageLayer,
    this.reader,
    this.sideBySide = false,
    this.onTranslate,
    this.onAskAi,
  });

  final String documentId;
  final PdfViewController controller;

  /// 0–1，按页数换算初始页（与 0.1.x 相同：`round(progress * total)`）。
  final double initialProgress;

  /// 1 起的页码与总页数。
  final void Function(int page, int total) onPageChanged;
  final Color matchColor;
  final Color activeMatchColor;
  final Color selectionColor;
  final void Function(String text) onCopy;
  final Widget Function(BuildContext context, Object error) errorBuilder;

  /// 叠在页面上的图层（如译文），不接收指针事件；返回 null 表示该页没有。
  /// [sideBySide] 时只叠在右侧副本上，左侧保持原页。
  final Widget? Function(int page, PageInfo info)? pageLayer;

  /// 文档模型与标注；为 null 时（没有解析结果）选区只能复制。
  final ReaderController? reader;
  final bool sideBySide;

  /// 选区菜单的「翻译」：文字、菜单锚点（全局坐标）与把译文存为笔记的回调。
  final void Function(
    String text,
    Rect anchor,
    void Function(String color, String note) addNote,
  )?
  onTranslate;

  /// 选区菜单的「问 AI」：文字、锚点与意图条带出的问题（null 为自由提问）。
  final void Function(String text, List<AnchorRange> anchors, String? prompt)?
  onAskAi;

  @override
  State<RustPdfView> createState() => _RustPdfViewState();
}

class _RustPdfViewState extends State<RustPdfView> {
  DocumentInfo? _info;
  Object? _error;
  final _vertical = ScrollController();
  final _horizontal = ScrollController();

  double _zoom = 1;
  Size _viewport = Size.zero;
  List<double> _offsets = const [];
  double _layoutWidth = 0;
  double _layoutZoom = 0;
  int _page = -1;
  bool _positioned = false;

  /// 每页每栏一个可见区域通知（键为 `页 * 2 + 栏`），按页内逻辑坐标。
  final _visible = <int, ValueNotifier<Rect?>>{};
  int _layoutColumns = 0;

  // 双指捏合：活动触点与起始状态。
  final _touches = <int, Offset>{};
  double? _pinchDistance;
  double _pinchZoom = 1;
  double _panZoomBase = 1;

  PdfTextSelection? _selection;
  bool _selecting = false;

  /// 复制按钮位置（视图坐标）；选区对不上块原文时在选择结束后出现，滚动时收起。
  Offset? _copyAnchor;
  final _focus = FocusNode();

  PdfTextMap? _textMap;
  ReaderContextMenuHandle? _menu;

  /// 菜单当前锚定的矩形（全局坐标），滚动时据此跟随。
  Rect? Function()? _menuAnchor;

  /// 选择结束后的异步换算以它丢弃过期结果。
  int _menuGeneration = 0;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _vertical.addListener(_onScroll);
    _horizontal.addListener(_onScroll);
    widget.controller.addListener(_onControllerChanged);
    widget.reader?.addListener(_onControllerChanged);
    unawaited(_open());
  }

  @override
  void didUpdateWidget(RustPdfView old) {
    super.didUpdateWidget(old);
    if (old.reader != widget.reader) {
      old.reader?.removeListener(_onControllerChanged);
      widget.reader?.addListener(_onControllerChanged);
    }
    if (!identical(old.reader?.source, widget.reader?.source)) {
      _closeMenu();
      _textMap = _buildTextMap(_info);
    }
    if (old.sideBySide != widget.sideBySide) {
      _closeMenu();
      // 换栏数后页面高度变化，停在原来那一页。
      final page = math.max(0, _page);
      _layoutWidth = 0;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_vertical.hasClients || page >= _offsets.length - 1) {
          return;
        }
        _vertical.jumpTo(
          math.min(
            _offsets[page] - _padding,
            _vertical.position.maxScrollExtent,
          ),
        );
        _onScroll();
      });
    }
  }

  PdfTextMap? _buildTextMap(DocumentInfo? info) {
    final document = widget.reader?.source;
    if (info == null || document == null || document.blocks.isEmpty) {
      return null;
    }
    return PdfTextMap(
      handle: info.handle,
      document: document,
      pages: info.pages,
    );
  }

  Future<void> _open() async {
    try {
      final info = await openLibraryPdf(widget.documentId);
      if (!mounted) {
        unawaited(RustBackend.instance.closePdf(handle: info.handle));
        return;
      }
      widget.controller.attach(info.handle, info.pages.length, _reveal);
      setState(() {
        _info = info;
        _selection = PdfTextSelection(info.handle);
        _textMap = _buildTextMap(info);
      });
    } catch (e) {
      log.e('[PdfView] 打开 PDF 失败', error: e);
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _closeMenu();
    widget.reader?.removeListener(_onControllerChanged);
    widget.controller
      ..removeListener(_onControllerChanged)
      ..detach();
    if (_info case final info?) {
      unawaited(RustBackend.instance.closePdf(handle: info.handle));
    }
    _vertical.dispose();
    _horizontal.dispose();
    _focus.dispose();
    for (final notifier in _visible.values) {
      notifier.dispose();
    }
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted && !_disposed) setState(() {});
  }

  // ── 排版 ──

  int get _columns => widget.sideBySide ? 2 : 1;

  double get _pageWidth =>
      (_viewport.width - _padding * (_columns + 1)) * _zoom / _columns;

  /// 第 [column] 栏页面左边在内容中的横坐标。
  double _columnLeft(int column) =>
      _padding * _zoom + column * (_pageWidth + _padding * _zoom);

  double _pageHeight(PageInfo page) => _pageWidth * page.height / page.width;

  /// 每页顶部在内容中的位置；末尾是内容总高。只在宽度或缩放变化时重算。
  void _layout() {
    final info = _info;
    if (info == null) return;
    if (_layoutWidth == _viewport.width &&
        _layoutZoom == _zoom &&
        _layoutColumns == _columns) {
      return;
    }
    _layoutWidth = _viewport.width;
    _layoutZoom = _zoom;
    _layoutColumns = _columns;
    final offsets = <double>[];
    var y = _padding * _zoom;
    for (final page in info.pages) {
      offsets.add(y);
      y += _pageHeight(page) + _padding * _zoom;
    }
    offsets.add(y);
    _offsets = offsets;
  }

  int _pageAt(double y) {
    var low = 0;
    var high = _offsets.length - 2;
    while (low < high) {
      final mid = (low + high + 1) ~/ 2;
      if (_offsets[mid] <= y) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    return low;
  }

  ValueNotifier<Rect?> _visibleOf(int page, int column) => _visible.putIfAbsent(
    page * 2 + column,
    () => ValueNotifier(_visibleRect(page, column)),
  );

  Rect? _visibleRect(int page, int column) {
    final info = _info;
    if (info == null || _offsets.isEmpty || !_vertical.hasClients) return null;
    if (page >= info.pages.length) return null;
    final top = _vertical.offset - _offsets[page];
    final left =
        (_horizontal.hasClients ? _horizontal.offset : 0) - _columnLeft(column);
    final view = Rect.fromLTWH(left, top, _viewport.width, _viewport.height);
    final pageRect =
        Offset.zero & Size(_pageWidth, _pageHeight(info.pages[page]));
    final visible = view.intersect(pageRect);
    return visible.isEmpty ? null : visible;
  }

  void _onScroll() {
    if (_copyAnchor != null && !_selecting) setState(() => _copyAnchor = null);
    if (_menuAnchor?.call() case final rect?) _menu?.updateVerticalAnchor(rect);
    for (final entry in _visible.entries) {
      entry.value.value = _visibleRect(entry.key ~/ 2, entry.key % 2);
    }
    final info = _info;
    if (info == null || _offsets.isEmpty || !_vertical.hasClients) return;
    final page = _pageAt(_vertical.offset + _viewport.height / 3);
    if (page != _page) {
      _page = page;
      widget.onPageChanged(page + 1, info.pages.length);
      // 预读当前页与下一页的字符与块对齐，第一次按下就能命中文字、标注随页出现。
      for (final p in [page, page + 1]) {
        if (p < info.pages.length) {
          _selection?.characters(p, () {});
          unawaited(_textMap?.load(p).then((_) => _onControllerChanged()));
        }
      }
    }
  }

  void _positionInitially() {
    final info = _info;
    if (_positioned || info == null || info.pages.isEmpty) return;
    _positioned = true;
    final total = info.pages.length;
    final page = (widget.initialProgress * total).round().clamp(1, total) - 1;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_vertical.hasClients) return;
      _vertical.jumpTo(
        math.min(_offsets[page] - _padding, _vertical.position.maxScrollExtent),
      );
      _onScroll();
    });
  }

  /// 命中矩形放到视口上三分之一处；放大时横向居中。
  void _reveal(PdfMatch match) {
    final info = _info;
    if (info == null || !_vertical.hasClients) return;
    final perPoint = _pageWidth / info.pages[match.page].width;
    final top = match.rects.map((r) => r.top).fold(double.infinity, math.min);
    final left = match.rects.map((r) => r.left).fold(double.infinity, math.min);
    final y = _offsets[match.page] + top * perPoint - _viewport.height / 3;
    _vertical.animateTo(
      y.clamp(0, _vertical.position.maxScrollExtent),
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
    if (_horizontal.hasClients && _zoom > 1) {
      final x = _columnLeft(0) + left * perPoint - _viewport.width / 2;
      _horizontal.jumpTo(x.clamp(0, _horizontal.position.maxScrollExtent));
    }
  }

  // ── 缩放 ──

  /// 以 [focal]（视口坐标）为中心缩放；内容等比放大，滚动偏移按同一比例换算。
  void _setZoom(double zoom, Offset focal) {
    final next = zoom.clamp(_minZoom, _maxZoom);
    if (next == _zoom || !_vertical.hasClients) return;
    final ratio = next / _zoom;
    final x = (_horizontal.hasClients ? _horizontal.offset : 0) + focal.dx;
    final y = _vertical.offset + focal.dy;
    setState(() => _zoom = next);
    _layout();
    // jumpTo 不按旧内容尺寸截断，下一次布局用新尺寸校正。
    _vertical.jumpTo(math.max(0, y * ratio - focal.dy));
    if (_horizontal.hasClients) {
      _horizontal.jumpTo(math.max(0, x * ratio - focal.dx));
    }
    _onScroll();
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final keyboard = HardwareKeyboard.instance;
    if (!keyboard.isControlPressed && !keyboard.isMetaPressed) return;
    // 页面比滚动视图先注册，抢在列表滚动之前处理。
    GestureBinding.instance.pointerSignalResolver.register(event, (event) {
      final dy = (event as PointerScrollEvent).scrollDelta.dy;
      _setZoom(_zoom * math.exp(-dy / 400), _local(event.position));
    });
  }

  Offset _local(Offset global) {
    final box = context.findRenderObject() as RenderBox?;
    return box?.globalToLocal(global) ?? global;
  }

  void _onPointerDown(PointerDownEvent event) {
    if (event.kind != PointerDeviceKind.touch) return;
    _touches[event.pointer] = event.position;
    if (_touches.length == 2) {
      final points = _touches.values.toList();
      _pinchDistance = (points[0] - points[1]).distance;
      _pinchZoom = _zoom;
      setState(() {});
    }
  }

  void _onPointerMove(PointerMoveEvent event) {
    if (!_touches.containsKey(event.pointer)) return;
    _touches[event.pointer] = event.position;
    final start = _pinchDistance;
    if (start == null || _touches.length < 2 || start == 0) return;
    final points = _touches.values.take(2).toList();
    final distance = (points[0] - points[1]).distance;
    _setZoom(
      _pinchZoom * distance / start,
      _local((points[0] + points[1]) / 2),
    );
  }

  void _onPointerUp(PointerEvent event) {
    if (_touches.remove(event.pointer) == null) return;
    if (_touches.length < 2 && _pinchDistance != null) {
      setState(() => _pinchDistance = null);
    }
  }

  // ── 文字选择 ──

  /// [global] 落在左栏（原页）的哪一页、页内哪一点（PDF 点）。
  /// 右栏译文副本上：[clamp] 时压回原页右缘（拖选越界），否则为 null。
  ({int page, Offset point})? _pagePoint(Offset global, {bool clamp = false}) {
    final info = _info;
    if (info == null || _offsets.isEmpty || !_vertical.hasClients) return null;
    final local = _local(global);
    var x =
        local.dx +
        (_horizontal.hasClients ? _horizontal.offset : 0) -
        _columnLeft(0);
    if (x > _pageWidth) {
      if (!clamp) return null;
      x = _pageWidth;
    }
    final y = local.dy + _vertical.offset;
    final page = _pageAt(y);
    final perPoint = _pageWidth / info.pages[page].width;
    return (
      page: page,
      point: Offset(x / perPoint, (y - _offsets[page]) / perPoint),
    );
  }

  PdfTextPosition? _positionAt(
    Offset global, {
    double? tolerance,
    bool clamp = false,
  }) {
    final selection = _selection;
    final at = _pagePoint(global, clamp: clamp);
    if (selection == null || at == null) return null;
    final chars = selection.characters(at.page, _onControllerChanged);
    if (chars == null) return null;
    final index = PdfTextSelection.hitTest(
      chars,
      at.point,
      tolerance: tolerance,
    );
    return index == null ? null : (page: at.page, index: index);
  }

  /// 页内矩形（PDF 点）的全局坐标。
  Rect _globalRect(int page, geo.Rect r) {
    final perPoint = _pageWidth / _info!.pages[page].width;
    final left =
        _columnLeft(0) - (_horizontal.hasClients ? _horizontal.offset : 0);
    final top = _offsets[page] - _vertical.offset;
    final box = context.findRenderObject()! as RenderBox;
    return box.localToGlobal(
          Offset(left + r.left * perPoint, top + r.top * perPoint),
        ) &
        Size((r.right - r.left) * perPoint, (r.bottom - r.top) * perPoint);
  }

  Rect? _union(Iterable<Rect> rects) =>
      rects.isEmpty ? null : rects.reduce((a, b) => a.expandToInclude(b));

  Rect? _selectionRect() {
    final range = _selection?.range;
    if (range == null) return null;
    return _union([
      for (var page = range.start.page; page <= range.end.page; page++)
        for (final r in _selection!.rects(page)) _globalRect(page, r),
    ]);
  }

  void _selectStart(Offset global) {
    _closeMenu();
    _menuGeneration++;
    final position = _positionAt(global, tolerance: 12);
    setState(() {
      _copyAnchor = null;
      if (position == null) {
        _selection?.clear();
        _selecting = false;
      } else {
        _selection!.start(position);
        _selecting = true;
      }
    });
    _focus.requestFocus();
  }

  void _selectUpdate(Offset global) {
    if (!_selecting) return;
    final position = _positionAt(global, clamp: true);
    if (position != null) setState(() => _selection!.extend(position));
  }

  Future<void> _selectEnd(Offset global) async {
    if (!_selecting) return;
    final selection = _selection!;
    final map = _textMap;
    final reader = widget.reader;
    setState(() => _selecting = false);
    final generation = ++_menuGeneration;
    final spans = map == null || reader == null
        ? const <PdfBlockSpan>[]
        : await map.spans(selection);
    final text = await selection.text();
    if (!mounted || generation != _menuGeneration || selection.isEmpty) return;
    final anchors = [
      for (final span in spans)
        if (map!.block(span.blockId) case final block?)
          if (span.end > span.start && span.end <= block.text.length)
            reader!.anchorFor(block, span.start, span.end),
    ];
    if (anchors.isEmpty || text.trim().isEmpty) {
      setState(() => _copyAnchor = _local(global));
      return;
    }
    _showSelectionMenu(text, anchors);
  }

  void _clearSelection() {
    _menuGeneration++;
    if (_selection?.isEmpty ?? true) return;
    setState(() {
      _selection!.clear();
      _copyAnchor = null;
    });
  }

  // ── 标注 ──

  static Highlight _legacy(ReaderHighlight h) => Highlight(
    id: h.id,
    documentId: '',
    text: h.text,
    note: h.note,
    color: h.color,
    createdAt: h.createdAt,
  );

  void _closeMenu() {
    final menu = _menu;
    _menu = null;
    _menuAnchor = null;
    menu?.remove();
  }

  ReaderHighlight? _current(String id) =>
      widget.reader?.highlights.where((h) => h.id == id).firstOrNull;

  void _onMenuDismissed() {
    _menu = null;
    _menuAnchor = null;
    if (!_disposed && mounted) _clearSelection();
  }

  /// 选区菜单：第一次高亮或写笔记时才建标注，之后的改色、笔记都落在同一条上。
  void _showSelectionMenu(String text, List<AnchorRange> anchors) {
    final reader = widget.reader;
    final rect = _selectionRect();
    if (reader == null || rect == null) return;
    String? created;
    ReaderHighlight? create(String color, {String? note}) {
      final existing = created == null ? null : _current(created!);
      if (existing != null) {
        reader.updateHighlight(existing.copyWith(color: color, note: note));
        return _current(existing.id);
      }
      final highlight = reader.addHighlight(anchors, color, note: note);
      created = highlight?.id;
      return highlight;
    }

    _menuAnchor = _selectionRect;
    _menu = showReaderContextMenu(
      context: context,
      selectionRect: rect,
      selectedText: text,
      onHighlight: (color) => create(color),
      onCopy: () => widget.onCopy(text),
      onTranslate: () => widget.onTranslate?.call(
        text,
        rect,
        (color, note) => create(color, note: note),
      ),
      onAskAi: (prompt) => widget.onAskAi?.call(text, anchors, prompt),
      onCreateForNote: () {
        final highlight = create(kDefaultHighlightColor);
        return highlight == null ? null : _legacy(highlight);
      },
      onNoteChanged: (id, note) {
        if (_current(id) case final h?) {
          reader.updateHighlight(h.copyWith(note: note));
        }
      },
      onDismiss: _onMenuDismissed,
    );
  }

  /// 点中的标注：同一页上它的行框；后建的标注画在上层，优先命中。
  ({ReaderHighlight highlight, int page, List<geo.Rect> rects})? _highlightAt(
    ({int page, Offset point}) at,
  ) {
    final map = _textMap;
    final reader = widget.reader;
    if (map == null || reader == null) return null;
    final glyphs = map.glyphs(at.page, _onControllerChanged);
    if (glyphs == null) return null;
    final tolerance = 4 * _info!.pages[at.page].width / _pageWidth;
    for (final h in reader.highlights.reversed) {
      final rects = map.highlightRects(at.page, h, glyphs);
      if (rects.any((r) => toRect(r).inflate(tolerance).contains(at.point))) {
        return (highlight: h, page: at.page, rects: rects);
      }
    }
    return null;
  }

  void _showHighlightMenu(
    ({ReaderHighlight highlight, int page, List<geo.Rect> rects}) hit,
  ) {
    final reader = widget.reader!;
    final h = hit.highlight;
    Rect? anchor() => _union(hit.rects.map((r) => _globalRect(hit.page, r)));
    final rect = anchor();
    if (rect == null) return;
    Haptics.soft();
    _menuAnchor = anchor;
    _menu = showReaderContextMenu(
      context: context,
      selectionRect: rect,
      selectedText: h.text,
      existingHighlight: _legacy(h),
      onHighlight: (color) {
        if (_current(h.id) case final current?) {
          reader.updateHighlight(current.copyWith(color: color));
        }
      },
      onCopy: () => widget.onCopy(h.text),
      onTranslate: () => widget.onTranslate?.call(h.text, rect, (color, note) {
        if (_current(h.id) case final current?) {
          reader.updateHighlight(current.copyWith(color: color, note: note));
        }
      }),
      onAskAi: (prompt) => widget.onAskAi?.call(h.text, h.ranges, prompt),
      onNoteChanged: (id, note) {
        if (_current(id) case final current?) {
          reader.updateHighlight(current.copyWith(note: note));
        }
      },
      onDelete: () => reader.removeHighlight(h.id),
      onDismiss: _onMenuDismissed,
    );
  }

  /// 本页字形还没对齐完时等它算完，再按点击那一刻的位置命中。
  Future<void> _onTap(Offset global) async {
    if (_menu != null || !(_selection?.isEmpty ?? true)) {
      _closeMenu();
      _clearSelection();
      return;
    }
    final generation = ++_menuGeneration;
    final at = _pagePoint(global);
    final map = _textMap;
    if (at == null || map == null) return;
    await map.load(at.page);
    if (!mounted || generation != _menuGeneration) return;
    if (_highlightAt(at) case final hit?) _showHighlightMenu(hit);
  }

  Future<void> _copy() async {
    final text = await _selection?.text() ?? '';
    if (text.trim().isEmpty || !mounted) return;
    widget.onCopy(text);
    _clearSelection();
  }

  Widget _copyButton() {
    final anchor = _copyAnchor;
    final visible = anchor != null && !(_selection?.isEmpty ?? true);
    return Positioned(
      left: ((anchor?.dx ?? 0) - 48).clamp(
        8,
        math.max(8, _viewport.width - 120),
      ),
      top: ((anchor?.dy ?? 0) + 12).clamp(
        8,
        math.max(8, _viewport.height - 48),
      ),
      child: AnimatedSwitcher(
        duration: kAnimFast,
        switchInCurve: kAnimCurve,
        switchOutCurve: kAnimCurveReverse,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween(begin: 0.92, end: 1.0).animate(animation),
            child: child,
          ),
        ),
        child: visible
            ? FilledButton.tonalIcon(
                key: ValueKey(anchor),
                onPressed: _copy,
                icon: const Icon(Symbols.content_copy_rounded, size: 18),
                label: Text(context.l10n.copy),
              )
            : const SizedBox.shrink(),
      ),
    );
  }

  // ── 构建 ──

  List<({List<geo.Rect> rects, Color color})> _overlays(int page) {
    final controller = widget.controller;
    final overlays = <({List<geo.Rect> rects, Color color})>[];
    final map = _textMap;
    final reader = widget.reader;
    if (map != null &&
        reader != null &&
        reader.highlights.isNotEmpty &&
        map.hasBlocks(page)) {
      final glyphs = map.glyphs(page, _onControllerChanged);
      if (glyphs != null) {
        for (final h in reader.highlights) {
          final rects = map.highlightRects(page, h, glyphs);
          if (rects.isEmpty) continue;
          overlays.add((
            rects: rects,
            color: Color(
              int.parse(h.color, radix: 16) | 0xFF000000,
            ).withAlpha(77),
          ));
        }
      }
    }
    for (var i = 0; i < controller.matches.length; i++) {
      final match = controller.matches[i];
      if (match.page != page) continue;
      overlays.add((
        rects: match.rects,
        color: i == controller.currentIndex
            ? widget.activeMatchColor
            : widget.matchColor,
      ));
    }
    final selected = _selection?.rects(page) ?? const [];
    if (selected.isNotEmpty) {
      overlays.add((rects: selected, color: widget.selectionColor));
    }
    return overlays;
  }

  @override
  Widget build(BuildContext context) {
    if (_error case final error?) return widget.errorBuilder(context, error);
    final info = _info;
    if (info == null) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.biggest;
        if (viewport != _viewport) {
          _viewport = viewport;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _onScroll();
          });
        }
        _layout();
        _positionInitially();
        final pinching = _pinchDistance != null;
        return Listener(
          onPointerDown: _onPointerDown,
          onPointerMove: _onPointerMove,
          onPointerUp: _onPointerUp,
          onPointerCancel: _onPointerUp,
          onPointerPanZoomStart: (_) => _panZoomBase = _zoom,
          onPointerPanZoomUpdate: (event) {
            if (event.scale != 1) {
              _setZoom(_panZoomBase * event.scale, event.localPosition);
            }
          },
          child: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.keyC, meta: true): _copy,
              const SingleActivator(LogicalKeyboardKey.keyC, control: true):
                  _copy,
            },
            child: Focus(
              focusNode: _focus,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: GestureDetector(
                      supportedDevices: const {PointerDeviceKind.mouse},
                      onPanStart: (d) => _selectStart(d.globalPosition),
                      onPanUpdate: (d) => _selectUpdate(d.globalPosition),
                      onPanEnd: (d) => _selectEnd(d.globalPosition),
                      child: GestureDetector(
                        onTapUp: (d) => _onTap(d.globalPosition),
                        onLongPressStart: (d) => _selectStart(d.globalPosition),
                        onLongPressMoveUpdate: (d) =>
                            _selectUpdate(d.globalPosition),
                        onLongPressEnd: (d) => _selectEnd(d.globalPosition),
                        child: _scrollArea(info, viewport, pinching),
                      ),
                    ),
                  ),
                  _copyButton(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _pageItem(DocumentInfo info, int index) {
    final page = info.pages[index];
    final size = Size(_pageWidth, _pageHeight(page));
    final original = PdfPageView(
      key: ValueKey('page:$index'),
      handle: info.handle,
      page: page,
      size: size,
      visible: _visibleOf(index, 0),
      overlays: _overlays(index),
    );
    final layer = widget.pageLayer?.call(index, page);
    Widget layered(Widget view) => layer == null
        ? view
        : SizedBox.fromSize(
            size: size,
            child: Stack(
              children: [
                view,
                Positioned.fill(child: IgnorePointer(child: layer)),
              ],
            ),
          );
    if (!widget.sideBySide) return layered(original);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        original,
        SizedBox(width: _padding * _zoom),
        layered(
          PdfPageView(
            key: ValueKey('translated:$index'),
            handle: info.handle,
            page: page,
            size: size,
            visible: _visibleOf(index, 1),
            overlays: const [],
          ),
        ),
      ],
    );
  }

  Widget _scrollArea(DocumentInfo info, Size viewport, bool pinching) =>
      Scrollbar(
        controller: _vertical,
        notificationPredicate: (n) => n.depth == 1,
        child: SingleChildScrollView(
          controller: _horizontal,
          scrollDirection: Axis.horizontal,
          physics: pinching ? const NeverScrollableScrollPhysics() : null,
          child: SizedBox(
            width: viewport.width * _zoom,
            height: viewport.height,
            child: ListView.builder(
              controller: _vertical,
              physics: pinching ? const NeverScrollableScrollPhysics() : null,
              padding: EdgeInsets.only(top: _padding * _zoom),
              itemCount: info.pages.length,
              itemExtentBuilder: (index, _) =>
                  _offsets[index + 1] - _offsets[index],
              itemBuilder: (context, index) => Listener(
                onPointerSignal: _onPointerSignal,
                behavior: HitTestBehavior.opaque,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: _pageItem(info, index),
                ),
              ),
            ),
          ),
        ),
      );
}
