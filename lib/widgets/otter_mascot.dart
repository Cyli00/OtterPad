import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/animation_constants.dart';

/// 问 AI 的水獭形象：照应用图标里的水獭画成矢量，跟随主题配色。
///
/// 平时是静止的一帧，每隔几秒眨一次眼、偶尔歪一下头；只有这几百毫秒
/// 会出帧，其余时间不重绘，不会拖着底栏的磨砂玻璃每帧重新模糊。
/// [active]（对话打开）时眯眼笑、竖起耳朵往上探一下，然后停住。
/// 系统开启「减少动态效果」时不眨眼、不歪头，状态直接切换。
class OtterMascot extends StatefulWidget {
  const OtterMascot({super.key, required this.size, this.active = false});

  final double size;
  final bool active;

  @override
  State<OtterMascot> createState() => _OtterMascotState();
}

class _OtterMascotState extends State<OtterMascot>
    with TickerProviderStateMixin {
  late final _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 170),
  );
  late final _tilt = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 720),
  );
  late final _perk = AnimationController(
    vsync: this,
    duration: kAnim,
    value: widget.active ? 1 : 0,
  );
  late final _perkCurve = CurvedAnimation(
    parent: _perk,
    curve: kAnimCurve,
    reverseCurve: kAnimCurveReverse,
  );
  late final _hop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  final _random = math.Random();
  Timer? _idle;
  int _blinks = 0;
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    if (_still) {
      _idle?.cancel();
      _idle = null;
      _blink.value = 0;
      _tilt.value = 0;
    } else {
      _idle ??= _scheduleIdle();
    }
  }

  @override
  void didUpdateWidget(OtterMascot old) {
    super.didUpdateWidget(old);
    if (old.active == widget.active) return;
    if (_still) {
      _perk.value = widget.active ? 1 : 0;
      return;
    }
    if (widget.active) {
      _perk.forward();
      _hop.forward(from: 0);
    } else {
      _perk.reverse();
    }
  }

  /// 眨眼间隔 2.5–6s 随机；每三四次眨眼里有一次顺带歪头。
  Timer _scheduleIdle() =>
      Timer(Duration(milliseconds: 2500 + _random.nextInt(3500)), () {
        if (!mounted || _still) return;
        _blinks++;
        unawaited(_blink.forward(from: 0).then((_) => _blink.reverse()));
        if (_blinks % 4 == 0 && !widget.active) _tilt.forward(from: 0);
        _idle = _scheduleIdle();
      });

  @override
  void dispose() {
    _idle?.cancel();
    _blink.dispose();
    _tilt.dispose();
    _perkCurve.dispose();
    _perk.dispose();
    _hop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = cs.brightness == Brightness.dark;
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: _OtterPainter(
          blink: _blink,
          tilt: _tilt,
          perk: _perkCurve,
          hop: _hop,
          disc: cs.primaryContainer,
          // 深色主题下也保持图标里的浅色水獭、深色线条，不跟着反色成黑水獭。
          fur: dark ? cs.onPrimaryContainer : cs.surfaceContainerLowest,
          ink: dark ? cs.surfaceContainerLowest : cs.onSurface,
          blush: cs.primary,
        ),
      ),
    );
  }
}

/// 在 100×100 的单位格里画：圆底上一颗从下缘探出来的水獭脑袋。
class _OtterPainter extends CustomPainter {
  _OtterPainter({
    required this.blink,
    required this.tilt,
    required this.perk,
    required this.hop,
    required this.disc,
    required this.fur,
    required this.ink,
    required this.blush,
  }) : super(repaint: Listenable.merge([blink, tilt, perk, hop]));

  final Animation<double> blink;
  final Animation<double> tilt;
  final Animation<double> perk;
  final Animation<double> hop;
  final Color disc;
  final Color fur;
  final Color ink;
  final Color blush;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 100;
    canvas.scale(s);
    final round = Path()
      ..addOval(Rect.fromCircle(center: const Offset(50, 50), radius: 50));
    canvas.drawPath(round, Paint()..color = disc);
    canvas.clipPath(round);

    final p = perk.value;
    // 打开对话时向上一跳：sin 半周，落回比平时高一点的位置。
    final jump = math.sin(hop.value * math.pi) * 7;
    // 歪头：一来一回的阻尼摆动，最大约 8°。
    final t = tilt.value;
    final angle = math.sin(t * math.pi * 2) * (1 - t) * .14;
    canvas
      ..translate(50, 92)
      ..rotate(angle)
      ..translate(-50, -92 - jump - p * 4);

    final stroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = fur;
    final solid = Paint()..color = ink;

    // 耳朵：对话打开时往上竖一点。
    for (final side in const [-1.0, 1.0]) {
      final ear = Offset(50 + side * 27, 33 - p * 3);
      canvas
        ..drawCircle(ear, 9.5, fill)
        ..drawCircle(ear, 9.5, stroke)
        ..drawArc(
          Rect.fromCircle(center: ear + Offset(side * .5, 1.5), radius: 4),
          side < 0 ? math.pi * .9 : math.pi * .1,
          side < 0 ? math.pi * .8 : -math.pi * .8,
          false,
          stroke..strokeWidth = 3.4,
        );
      stroke.strokeWidth = 4.6;
    }

    // 脑袋：下缘伸出圆底，像从水里探出头。
    final head = Rect.fromCenter(
      center: const Offset(50, 66),
      width: 78,
      height: 72,
    );
    canvas
      ..drawOval(head, fill)
      ..drawOval(head, stroke);

    // 腮红
    final cheek = Paint()..color = blush.withValues(alpha: .18 + p * .1);
    for (final side in const [-1.0, 1.0]) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(50 + side * 22, 70),
          width: 11,
          height: 6,
        ),
        cheek,
      );
    }

    // 眼睛：平时圆眼带高光，眨眼时压扁；对话打开时换成眯眼笑。
    final open = 1 - Curves.easeIn.transform(blink.value);
    for (final side in const [-1.0, 1.0]) {
      final eye = Offset(50 + side * 13, 56);
      if (p < 1) {
        final h = 13 * open * (1 - p);
        if (h > 1.5) {
          canvas.drawOval(
            Rect.fromCenter(center: eye, width: 10.5, height: h),
            solid,
          );
          if (h > 7) {
            canvas.drawCircle(
              eye + Offset(1.4, -h * .18),
              1.9,
              Paint()..color = fur,
            );
          }
        } else {
          canvas.drawLine(
            eye - const Offset(4.5, 0),
            eye + const Offset(4.5, 0),
            stroke,
          );
        }
      }
      if (p > 0) {
        canvas.drawArc(
          Rect.fromCenter(
            center: eye + const Offset(0, 2),
            width: 11,
            height: 9,
          ),
          math.pi * 1.1,
          math.pi * .8,
          false,
          Paint()
            ..color = ink.withValues(alpha: p)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // 鼻子与高光
    final nose = Rect.fromCenter(
      center: const Offset(50, 67),
      width: 13,
      height: 9,
    );
    canvas
      ..drawOval(nose, solid)
      ..drawOval(
        Rect.fromCenter(center: const Offset(48, 65.5), width: 5, height: 2.6),
        Paint()..color = fur.withValues(alpha: .85),
      );

    // 嘴：鼻子下面一个小小的 w
    final mouth = Path()
      ..moveTo(50, 71.5)
      ..lineTo(50, 74)
      ..moveTo(42, 73)
      ..quadraticBezierTo(46, 78.5, 50, 74)
      ..quadraticBezierTo(54, 78.5, 58, 73);
    canvas.drawPath(mouth, stroke..strokeWidth = 3.6);

    // 胡须
    final whisker = stroke..strokeWidth = 2.8;
    for (final side in const [-1.0, 1.0]) {
      canvas
        ..drawLine(
          Offset(50 + side * 26, 64),
          Offset(50 + side * 40, 62),
          whisker,
        )
        ..drawLine(
          Offset(50 + side * 26, 69),
          Offset(50 + side * 39, 70.5),
          whisker,
        );
    }
  }

  @override
  bool shouldRepaint(_OtterPainter old) =>
      old.disc != disc ||
      old.fur != fur ||
      old.ink != ink ||
      old.blush != blush ||
      old.blink != blink ||
      old.tilt != tilt ||
      old.perk != perk ||
      old.hop != hop;
}
