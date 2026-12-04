import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/widgets/otter_mascot.dart';

// 问 AI 的水獭平时静止，只在眨眼、歪头和开合对话时出帧：它在磨砂底栏里，
// 每出一帧底栏都要重新模糊一次。
Future<int> _framesOver(WidgetTester tester, Duration span) async {
  var frames = 0;
  final steps = span.inMilliseconds ~/ 16;
  for (var i = 0; i < steps; i++) {
    if (tester.binding.hasScheduledFrame) frames++;
    await tester.pump(const Duration(milliseconds: 16));
  }
  return frames;
}

Widget _app(bool active, {bool reduceMotion = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Center(child: OtterMascot(size: 30, active: active)),
  ),
);

void main() {
  testWidgets('idle otter draws only a few frames a second', (tester) async {
    await tester.pumpWidget(_app(false));
    final frames = await _framesOver(tester, const Duration(seconds: 20));
    // 20 秒约 1250 帧；眨眼和偶尔歪头加起来远少于此。
    expect(frames, lessThan(400));
    expect(frames, greaterThan(0));
  });

  testWidgets('opening the chat animates once, then settles', (tester) async {
    await tester.pumpWidget(_app(false));
    await tester.pumpWidget(_app(true));
    await tester.pump(const Duration(seconds: 1));
    final frames = await _framesOver(tester, const Duration(seconds: 2));
    expect(frames, lessThan(60));
  });

  testWidgets('reduced motion never animates', (tester) async {
    await tester.pumpWidget(_app(false, reduceMotion: true));
    await tester.pump();
    await tester.pumpWidget(_app(true, reduceMotion: true));
    await tester.pump();
    expect(await _framesOver(tester, const Duration(seconds: 10)), 0);
  });
}
