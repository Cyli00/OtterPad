import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/l10n/app_localizations.dart';
import 'package:otter_pad/pages/reader/widgets/reader_bottom_bar.dart';
import 'package:otter_pad/pages/reader/widgets/reader_docked_pane.dart';
import 'package:otter_pad/providers/document_translation_provider.dart';
import 'package:otter_pad/providers/reader_settings_provider.dart';
import 'package:otter_pad/widgets/ai_orb.dart';

// 底栏的问 AI 光球在磨砂底栏里：一直转会拖着整条栏每帧重新模糊。
// 它平时静止，只在点击唤起后转一圈、以及对话面板开着时转。
Future<int> _framesOver(WidgetTester tester, Duration span) async {
  var frames = 0;
  for (var i = 0; i < span.inMilliseconds ~/ 16; i++) {
    if (tester.binding.hasScheduledFrame) frames++;
    await tester.pump(const Duration(milliseconds: 16));
  }
  return frames;
}

Widget _bar({bool active = false}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    body: Align(
      alignment: Alignment.bottomCenter,
      child: ReaderBottomBar(
        readerSettings: const ReaderSettingsState(),
        translation: const DocumentTranslationState(),
        activeDock: active ? ReaderDockPane.askAi : null,
        onOpenOutline: () {},
        onTranslate: () {},
        onCycleTranslationMode: () {},
        onAskAi: () {},
        onOpenNotes: () {},
        onOpenTheme: () {},
      ),
    ),
  ),
);

void main() {
  testWidgets('the idle orb draws no frames', (tester) async {
    await tester.pumpWidget(_bar());
    await tester.pump(const Duration(milliseconds: 500));
    expect(await _framesOver(tester, const Duration(seconds: 3)), 0);
  });

  testWidgets('a tap spins the orb once, then it stops', (tester) async {
    await tester.pumpWidget(_bar());
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byType(AiOrb));
    expect(
      await _framesOver(tester, const Duration(seconds: 1)),
      greaterThan(50),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(); // 停下时那一次重建
    expect(await _framesOver(tester, const Duration(seconds: 2)), 0);
  });

  testWidgets('the orb spins while the chat pane is open', (tester) async {
    await tester.pumpWidget(_bar(active: true));
    expect(
      await _framesOver(tester, const Duration(seconds: 2)),
      greaterThan(100),
    );
    await tester.pumpWidget(_bar());
    await tester.pump(const Duration(milliseconds: 500));
    expect(await _framesOver(tester, const Duration(seconds: 2)), 0);
  });
}
