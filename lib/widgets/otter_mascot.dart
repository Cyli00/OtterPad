import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/animation_constants.dart';
import 'otter_mascot_paths.dart';

/// 问 AI 的水獭形象：应用图标里那只捧着书的水獭，描成矢量，跟随主题配色。
///
/// 平时是静止的一帧，每隔几秒眨一次眼、偶尔歪一下头；只有这几百毫秒
/// 会出帧，其余时间不重绘，不会拖着底栏的磨砂玻璃每帧重新模糊。
/// [active]（对话打开）时往上探一下、眯眼笑，然后停住。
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
  late final _smile = AnimationController(
    vsync: this,
    duration: kAnim,
    value: widget.active ? 1 : 0,
  );
  late final _smileCurve = CurvedAnimation(
    parent: _smile,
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
      _smile.value = widget.active ? 1 : 0;
      return;
    }
    if (widget.active) {
      _smile.forward();
      _hop.forward(from: 0);
    } else {
      _smile.reverse();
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
    _smileCurve.dispose();
    _smile.dispose();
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
          smile: _smileCurve,
          hop: _hop,
          disc: cs.primaryContainer,
          // 深色主题下也保持图标里的浅色水獭、深色线条，不跟着反色成黑水獭。
          fur: dark ? cs.onPrimaryContainer : cs.surfaceContainerLowest,
          ink: dark ? cs.surfaceContainerLowest : cs.onSurface,
        ),
      ),
    );
  }
}

/// 在 100×100 的单位格里画：圆底上的水獭取自图标，眼睛单独画以便眨眼和眯眼笑。
class _OtterPainter extends CustomPainter {
  _OtterPainter({
    required this.blink,
    required this.tilt,
    required this.smile,
    required this.hop,
    required this.disc,
    required this.fur,
    required this.ink,
  }) : super(repaint: Listenable.merge([blink, tilt, smile, hop]));

  final Animation<double> blink;
  final Animation<double> tilt;
  final Animation<double> smile;
  final Animation<double> hop;
  final Color disc;
  final Color fur;
  final Color ink;

  static final Path _fill = _decode(otterFillPath);
  static final Path _ink = _decode(otterInkPath)
    ..fillType = PathFillType.evenOdd;

  /// 图标里两只眼睛的中心与大小（单位格）。
  static const _eyes = [Offset(34.9, 31.1), Offset(64.8, 31.1)];
  static const _eyeSize = Size(9.2, 11.4);

  static Path _decode(List<double> d) {
    final path = Path();
    var i = 0;
    while (i < d.length) {
      switch (d[i++]) {
        case 0:
          path.moveTo(d[i++], d[i++]);
        case 1:
          path.lineTo(d[i++], d[i++]);
        case 2:
          path.cubicTo(d[i++], d[i++], d[i++], d[i++], d[i++], d[i++]);
        default:
          path.close();
      }
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 100;
    canvas.scale(s);
    final round = Path()
      ..addOval(Rect.fromCircle(center: const Offset(50, 50), radius: 50));
    canvas.drawPath(round, Paint()..color = disc);
    canvas.clipPath(round);

    final p = smile.value;
    // 打开对话时向上一跳：sin 半周，落回比平时高一点的位置。
    final jump = math.sin(hop.value * math.pi) * 7;
    // 歪头：一来一回的阻尼摆动，最大约 8°。
    final t = tilt.value;
    final angle = math.sin(t * math.pi * 2) * (1 - t) * .14;
    canvas
      ..translate(50, 100)
      ..rotate(angle)
      ..translate(-50, -100 - jump);

    final solid = Paint()..color = ink;
    canvas
      ..drawPath(_fill, Paint()..color = fur)
      ..drawPath(_ink, solid);

    // 眼睛：平时是图标里的圆眼带高光，眨眼时压扁；对话打开时换成眯眼笑。
    final stroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4
      ..strokeCap = StrokeCap.round;
    final open = 1 - Curves.easeIn.transform(blink.value);
    for (final eye in _eyes) {
      final h = _eyeSize.height * open * (1 - p);
      if (p < 1) {
        if (h > 1.5) {
          canvas.drawOval(
            Rect.fromCenter(center: eye, width: _eyeSize.width, height: h),
            solid,
          );
          if (h > 6) {
            canvas.drawCircle(
              eye + Offset(.2, -h * .15),
              1.6,
              Paint()..color = fur,
            );
          }
        } else {
          canvas.drawLine(
            eye - const Offset(4, 0),
            eye + const Offset(4, 0),
            stroke,
          );
        }
      }
      if (p > 0) {
        canvas.drawArc(
          Rect.fromCenter(
            center: eye + const Offset(0, 2),
            width: 10,
            height: 8,
          ),
          math.pi * 1.1,
          math.pi * .8,
          false,
          stroke..color = ink.withValues(alpha: p),
        );
        stroke.color = ink;
      }
    }
  }

  @override
  bool shouldRepaint(_OtterPainter old) =>
      old.disc != disc ||
      old.fur != fur ||
      old.ink != ink ||
      old.blink != blink ||
      old.tilt != tilt ||
      old.smile != smile ||
      old.hop != hop;
}
