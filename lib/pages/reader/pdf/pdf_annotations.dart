import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../../../core/app_logger.dart';
import '../../../core/rust_backend.dart';
import '../../../src/rust/document/regions.dart';
import '../../../src/rust/api/document.dart';
import '../../../src/rust/api/pdf.dart';
import '../../../src/rust/document.dart';
import '../../../src/rust/pdf.dart';
import '../../../src/rust/pdf/geometry.dart' as geo;
import '../../reader2/reader_controller.dart';
import 'pdf_selection.dart';

/// 选区落在某个文档块上的部分：块原文中的 UTF-16 区间。
typedef PdfBlockSpan = ({String blockId, int start, int end});

/// 文档块与 PDF 字形的对应：按页向 Rust 请求并缓存（最多 [_cachePages] 页），
/// 用于在页面上画标注、把 PDF 选区换算成块锚点、命中已有标注。
class PdfTextMap {
  PdfTextMap({
    required this.handle,
    required this.document,
    required this.pages,
  }) {
    for (var i = 0; i < document.blocks.length; i++) {
      final regions = i < document.blockRegions.length
          ? document.blockRegions[i]
          : const <PageRegion>[];
      for (final page in regions.map((r) => r.page).toSet()) {
        (_blocksByPage[page] ??= []).add(i);
      }
    }
  }

  final BigInt handle;
  final ReaderDocument document;
  final List<PageInfo> pages;

  static const _cachePages = 16;
  final _blocksByPage = <int, List<int>>{};
  final _glyphs = <int, Map<String, List<PdfBlockGlyph>>>{};
  final _loading = <int, Future<void>>{};

  bool hasBlocks(int page) => _blocksByPage.containsKey(page);

  /// 已缓存则同步返回；否则开始加载并返回 null，加载完成后调用 [onLoaded]。
  Map<String, List<PdfBlockGlyph>>? glyphs(int page, void Function() onLoaded) {
    final cached = _glyphs.remove(page);
    if (cached != null) {
      _glyphs[page] = cached;
      return cached;
    }
    if (hasBlocks(page)) unawaited(load(page).then((_) => onLoaded()));
    return null;
  }

  Future<void> load(int page) {
    if (_glyphs.containsKey(page)) return Future.value();
    // 回调用代码块：箭头函数会返回被移除的 Future（即本身），whenComplete 将永远等待它。
    return _loading[page] ??= _align(page).whenComplete(() {
      _loading.remove(page);
    });
  }

  Future<void> _align(int page) async {
    final blocks = [
      for (final i in _blocksByPage[page] ?? const <int>[])
        PdfTextBlock(
          id: document.blocks[i].id,
          text: document.blocks[i].text,
          regions: [
            for (final r in document.blockRegions[i])
              if (r.page < pages.length)
                geo.LayoutRegion(
                  page: r.page,
                  bounds: geo.Rect(
                    left: r.left * pages[r.page].width,
                    top: r.top * pages[r.page].height,
                    right: r.right * pages[r.page].width,
                    bottom: r.bottom * pages[r.page].height,
                  ),
                ),
          ],
        ),
    ];
    try {
      final result = await RustBackend.instance.alignPdfPage(
        handle: handle,
        page: page,
        blocks: blocks,
        taskId: rustTaskId('pdf-align'),
      );
      _glyphs[page] = {for (final b in result) b.blockId: b.glyphs};
      while (_glyphs.length > _cachePages) {
        _glyphs.remove(_glyphs.keys.first);
      }
    } catch (e) {
      if (!isCancellation(e)) log.d('[PdfView] 第 ${page + 1} 页文字对齐失败：$e');
      _glyphs[page] = const {};
    }
  }

  /// 标注在 [page] 上的行框（PDF 点）；按块分别合并，不同栏的块不会连成一行。
  List<geo.Rect> highlightRects(
    int page,
    ReaderHighlight highlight,
    Map<String, List<PdfBlockGlyph>> glyphs,
  ) => [
    for (final range in highlight.ranges)
      if (range.language == 'source')
        ...mergeLineRects([
          for (final g in glyphs[range.blockId] ?? const <PdfBlockGlyph>[])
            if (g.sourceStart >= range.start.toInt() &&
                g.sourceEnd <= range.end.toInt())
              g.bounds,
        ]),
  ];

  /// 选区覆盖的块区间；选区跨页时同一块的各段合并。只读取已对齐的字形，未对上的文字不产生锚点。
  Future<List<PdfBlockSpan>> spans(PdfTextSelection selection) async {
    final range = selection.range;
    if (range == null) return const [];
    final spans = <String, (int, int)>{};
    for (var page = range.start.page; page <= range.end.page; page++) {
      await load(page);
      final from = page == range.start.page ? range.start.index : 0;
      final to = page == range.end.page ? range.end.index : 1 << 30;
      for (final MapEntry(key: id, value: glyphs)
          in (_glyphs[page] ?? const {}).entries) {
        for (final g in glyphs) {
          if (g.index < from || g.index > to) continue;
          final (s, e) = spans[id] ?? (g.sourceStart, g.sourceEnd);
          spans[id] = (math.min(s, g.sourceStart), math.max(e, g.sourceEnd));
        }
      }
    }
    final order = {
      for (var i = 0; i < document.blocks.length; i++) document.blocks[i].id: i,
    };
    final ids = spans.keys.toList()
      ..sort((a, b) => (order[a] ?? 0).compareTo(order[b] ?? 0));
    return [
      for (final id in ids)
        (blockId: id, start: spans[id]!.$1, end: spans[id]!.$2),
    ];
  }

  Block? block(String id) =>
      document.blocks.where((b) => b.id == id).firstOrNull;
}

/// 同一块内的字框按行合并：垂直重叠过半归为一行，整行取统一的上下边；
/// 行内水平间隙超过两倍行高（栏间距一类）才断开。首字下沉等远高于正文的字形单独成框，
/// 否则会把所在行撑高、盖住下面几行。
List<geo.Rect> mergeLineRects(List<geo.Rect> boxes) {
  final rects =
      boxes.where((r) => r.right > r.left && r.bottom > r.top).toList()
        ..sort((a, b) => a.top.compareTo(b.top));
  if (rects.isEmpty) return const [];
  final heights = [for (final r in rects) r.bottom - r.top]..sort();
  final tall = heights[heights.length ~/ 2] * 1.8;
  final result = [
    for (final r in rects)
      if (r.bottom - r.top > tall) r,
  ];
  final lines = <({double top, double bottom, List<geo.Rect> boxes})>[];
  for (final r in rects) {
    if (r.bottom - r.top > tall) continue;
    final at = lines.lastIndexWhere((l) {
      final overlap = math.min(l.bottom, r.bottom) - math.max(l.top, r.top);
      return overlap > math.min(l.bottom - l.top, r.bottom - r.top) * .5;
    });
    if (at < 0) {
      lines.add((top: r.top, bottom: r.bottom, boxes: [r]));
    } else {
      final l = lines[at];
      lines[at] = (
        top: math.min(l.top, r.top),
        bottom: math.max(l.bottom, r.bottom),
        boxes: l.boxes..add(r),
      );
    }
  }
  for (final line in lines) {
    line.boxes.sort((a, b) => a.left.compareTo(b.left));
    final gap = (line.bottom - line.top) * 2;
    var left = line.boxes.first.left;
    var right = line.boxes.first.right;
    for (final r in line.boxes.skip(1)) {
      if (r.left - right > gap) {
        result.add(
          geo.Rect(
            left: left,
            top: line.top,
            right: right,
            bottom: line.bottom,
          ),
        );
        left = r.left;
      }
      right = math.max(right, r.right);
    }
    result.add(
      geo.Rect(left: left, top: line.top, right: right, bottom: line.bottom),
    );
  }
  return result;
}

Rect toRect(geo.Rect r) => Rect.fromLTRB(r.left, r.top, r.right, r.bottom);
