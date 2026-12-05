import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:motor/motor.dart';

import '../../../core/animation_constants.dart';

/// 阅读器上下工具栏：收放时整栏滑出屏幕边缘。
///
/// 只做位移，栏下的正文不随之改变尺寸；栏内容包在 [RepaintBoundary] 里，
/// 动画每帧只合成不重绘。收起后停掉栏内的 ticker（如问 AI 光球的自转）。
class ReaderSlidingBar extends StatelessWidget {
  const ReaderSlidingBar({
    super.key,
    required this.shown,
    required this.edge,
    required this.onHeight,
    required this.child,
    this.bounce = false,
  }) : assert(edge == AxisDirection.up || edge == AxisDirection.down);

  final ValueListenable<bool> shown;

  /// 栏贴着的边：[AxisDirection.up] 向上收起，[AxisDirection.down] 向下收起。
  final AxisDirection edge;

  /// 栏的布局高度变化时回调，供页面给正文让出空间。
  final ValueChanged<double> onHeight;

  /// 出现时带一点过冲；只用于不贴边的悬浮栏。
  final bool bounce;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final sign = edge == AxisDirection.up ? -1.0 : 1.0;
    final animate = !MediaQuery.disableAnimationsOf(context);
    final bar = ValueListenableBuilder<bool>(
      valueListenable: shown,
      builder: (context, shown, child) => IgnorePointer(
        ignoring: !shown,
        child: SingleMotionBuilder(
          motion: bounce ? kMotionSpatialFast : kMotionSpatialSteady,
          value: shown ? 0.0 : 1.0,
          active: animate,
          builder: (context, t, child) => FractionalTranslation(
            translation: Offset(0, sign * (bounce ? t : t.clamp(0.0, 1.0))),
            child: child,
          ),
          child: TickerMode(enabled: shown, child: child!),
        ),
      ),
      child: _HeightReporter(
        onHeight: onHeight,
        child: RepaintBoundary(child: child),
      ),
    );
    // 位移不算溢出，外层 Stack 不会裁掉它：顶栏收起后会停在安全区上方，
    // 正好叠在系统状态栏上。顶栏裁在自身范围内，收起时缩进状态栏下沿。
    // 底栏滑出屏幕底边，不用裁；悬浮底栏还要留出回弹和阴影。
    return edge == AxisDirection.up ? ClipRect(child: bar) : bar;
  }
}

class _HeightReporter extends SingleChildRenderObjectWidget {
  const _HeightReporter({required this.onHeight, super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderHeightReporter(onHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderHeightReporter renderObject,
  ) => renderObject.onHeight = onHeight;
}

class _RenderHeightReporter extends RenderProxyBox {
  _RenderHeightReporter(this.onHeight);

  ValueChanged<double> onHeight;
  double? _reported;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (height == _reported) return;
    _reported = height;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (attached) onHeight(height);
    });
  }
}
