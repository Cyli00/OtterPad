import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otter_pad/pages/reader/widgets/reader_sliding_bar.dart';

// 阅读页整页在 SafeArea 里，顶栏叠在正文上、收起时只做位移。位移不算溢出，
// 外层 Stack 不裁，收起的顶栏曾停在安全区上方，正好盖在系统状态栏上。
const _statusBar = 40.0;
const _barColor = Color(0xFFFF0000);

Future<int> _barPixelsInStatusBar(WidgetTester tester, GlobalKey key) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage();
    return (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  });
  final width = boundary.size.width.toInt();
  var count = 0;
  for (var y = 0; y < _statusBar; y++) {
    for (var x = 0; x < width; x++) {
      final i = (y * width + x) * 4;
      if (bytes!.getUint8(i) > 200 && bytes.getUint8(i + 1) < 60) count++;
    }
  }
  return count;
}

void main() {
  testWidgets('a hidden top bar stays out of the status bar', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: _statusBar);
    addTearDown(tester.view.reset);
    final shown = ValueNotifier(true);
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: ReaderSlidingBar(
                      shown: shown,
                      edge: AxisDirection.up,
                      onHeight: (_) {},
                      child: const ColoredBox(
                        color: _barColor,
                        child: SizedBox(height: 56),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(await _barPixelsInStatusBar(tester, key), 0);

    shown.value = false;
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(await _barPixelsInStatusBar(tester, key), 0);
    }
    await tester.pumpAndSettle();
    expect(await _barPixelsInStatusBar(tester, key), 0);
  });
}
