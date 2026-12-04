import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/widgets/ai_orb.dart';

// 光球出现在对话标题、每条回答开头、空状态和选区菜单里；对话停靠在阅读器旁时
// 会一直开着。空闲时光球不能拖着整个窗口每帧重绘。
Future<int> _framesOver(WidgetTester tester, Duration span) async {
  var frames = 0;
  final steps = span.inMilliseconds ~/ 16;
  for (var i = 0; i < steps; i++) {
    if (tester.binding.hasScheduledFrame) frames++;
    await tester.pump(const Duration(milliseconds: 16));
  }
  return frames;
}

Widget _app({bool thinking = false, bool reduceMotion = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Column(
      children: [
        AiOrb(size: 18, thinking: thinking),
        const AiOrb(size: 64),
        for (var i = 0; i < 4; i++) const AiOrb(size: 20, glow: false),
      ],
    ),
  ),
);

void main() {
  testWidgets('idle orbs draw no frames', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pump();
    expect(await _framesOver(tester, const Duration(seconds: 5)), 0);
  });

  testWidgets('a thinking orb spins, then settles when it stops', (
    tester,
  ) async {
    await tester.pumpWidget(_app(thinking: true));
    expect(
      await _framesOver(tester, const Duration(seconds: 1)),
      greaterThan(50),
    );
    await tester.pumpWidget(_app());
    await tester.pump();
    expect(await _framesOver(tester, const Duration(seconds: 2)), 0);
  });

  testWidgets('reduced motion never spins', (tester) async {
    await tester.pumpWidget(_app(thinking: true, reduceMotion: true));
    await tester.pump();
    expect(await _framesOver(tester, const Duration(seconds: 2)), 0);
  });
}
