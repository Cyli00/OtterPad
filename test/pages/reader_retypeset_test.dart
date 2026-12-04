import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/pages/reader/widgets/reader_background.dart';
import 'package:otter_pad/pages/reader2/reader_controller.dart';
import 'package:otter_pad/pages/reader2/reader_layout.dart';
import 'package:otter_pad/pages/reader2/reader_surface.dart';
import 'package:otter_pad/providers/reader_settings_provider.dart';
import 'package:otter_pad/src/rust/api/document.dart';
import 'package:otter_pad/src/rust/document.dart';

// 阅读器的动画不能每帧重新排版整篇文档：收放工具栏时滚动模式什么都不重算、
// 分页模式只按新页高重新分页；主题色渐变时只在开头和结束各排一次。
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

  testWidgets('an animated accent colour typesets at the start and the end', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final controller = ReaderController(_document());
    addTearDown(controller.dispose);
    final seed = ValueNotifier<Color>(Colors.orange);
    addTearDown(seed.dispose);
    final background = ValueNotifier(ReaderTheme.sepia);
    addTearDown(background.dispose);

    var typesets = 0;
    final print = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message?.startsWith('[reader2] layout') ?? false) typesets++;
    };

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([seed, background]),
        builder: (context, _) => MaterialApp(
          theme: ThemeData(colorSchemeSeed: seed.value),
          home: Builder(
            builder: (context) => Theme(
              data: buildReaderThemeData(Theme.of(context), background.value),
              child: Scaffold(body: ReaderSurface(controller: controller)),
            ),
          ),
        ),
      ),
    );
    typesets = 0;

    // 外观面板里换强调色：应用主题渐变约 200ms，每帧链接色都在变。
    seed.value = Colors.purple;
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    await tester.pump(const Duration(milliseconds: 200));
    final afterAccent = typesets;

    // 换阅读背景不渐变，下一帧就要用新颜色排好。
    background.value = ReaderTheme.green;
    await tester.pump();
    final afterBackground = typesets;
    debugPrint = print;

    expect(afterAccent, 2);
    expect(afterBackground, 3);
  });
}
