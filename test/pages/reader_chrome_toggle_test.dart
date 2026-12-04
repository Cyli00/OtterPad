import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/pages/reader2/reader_controller.dart';
import 'package:otter_pad/pages/reader2/reader_layout.dart';
import 'package:otter_pad/pages/reader2/reader_surface.dart';
import 'package:otter_pad/src/rust/api/document.dart';
import 'package:otter_pad/src/rust/document.dart';

// 收放阅读器工具栏不能重新排版整篇文档：滚动模式什么都不重算，分页模式
// 只按新页高重新分页。
ReaderDocument _document() {
  final blocks = [
    for (var i = 0; i < 60; i++)
      () {
        final text = List.filled(6, 'Paragraph $i keeps going.').join(' ');
        return Block(
          id: 'b$i',
          kind: BlockKind.paragraph,
          sourceRegions: const [],
          text: text,
          markdown: text,
          revision: 'b$i',
          runs: [
            InlineRun(
              text: text,
              bold: false,
              italic: false,
              code: false,
              strike: false,
            ),
          ],
        );
      }(),
  ];
  return ReaderDocument(
    version: 1,
    blocks: blocks,
    translationKeys: List.filled(blocks.length, ''),
    figures: const [],
    figureAssets: const [],
    figureImages: const [],
    assetDirectory: '',
    references: const [],
    blockRegions: const [],
  );
}

void main() {
  for (final mode in ReaderMode.values) {
    testWidgets('toggling the toolbars never re-typesets ($mode)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final controller = ReaderController(_document())
        ..mode = mode
        ..location = const ReaderLocation(30, 0);
      addTearDown(controller.dispose);
      final shown = ValueNotifier(true);
      addTearDown(shown.dispose);

      var typesets = 0;
      final print = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {
        if (message?.startsWith('[reader2] layout') ?? false) typesets++;
      };

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ReaderSurface(
              controller: controller,
              chromeInsets: const EdgeInsets.only(top: 56, bottom: 64),
              chromeVisible: shown,
            ),
          ),
        ),
      );
      expect(typesets, 1);
      int? pageCount() => mode == ReaderMode.paged
          ? (tester.widget<PageView>(find.byType(PageView)).childrenDelegate
                    as SliverChildBuilderDelegate)
                .childCount
          : null;
      final pages = pageCount();

      final reading = find.textContaining(
        'Paragraph 30 keeps',
        findRichText: true,
      );
      expect(reading, findsOneWidget);
      for (final visible in [false, true, false]) {
        shown.value = visible;
        // 收放后的第一帧就停在原来的段落，不先闪到别的页。
        await tester.pump();
        expect(reading, findsOneWidget);
        await tester.pumpAndSettle();
      }
      debugPrint = print;
      expect(typesets, 1);
      if (mode == ReaderMode.paged) {
        // 栏收起后每页多出栏高，页数变少。
        expect(pageCount(), lessThan(pages!));
      }
    });
  }
}
