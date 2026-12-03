import 'package:flutter/material.dart';

import '../core/design_tokens.dart';
import '../core/elevation.dart';
import '../core/folio_look.dart';

/// 悬浮面板：一张浮在内容上方的纸——当前主题的实色纸面 + 细线描边 +
/// 浮层工具条阴影。用于悬浮底栏、阅读器工具栏与问 AI 输入框。
///
/// [radius] 为 null 时是胶囊形（两端全圆）。
class FloatingSurface extends StatelessWidget {
  const FloatingSurface({
    super.key,
    required this.child,
    this.radius,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final double? radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: cs.surfaceContainerLowest,
        shape: radius == null
            ? StadiumBorder(side: AppStroke.side(cs))
            : AppShape.of(radius!, side: AppStroke.side(cs)),
        shadows: AppShadows.bar,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// 悬浮底栏开关打开时用 [FloatingSurface]，关闭时退回平铺的实色面板。
class BarSurface extends StatelessWidget {
  const BarSurface({
    super.key,
    required this.child,
    this.radius,
    this.padding = EdgeInsets.zero,
    this.solidColor,
  });

  final Widget child;
  final double? radius;
  final EdgeInsetsGeometry padding;
  final Color? solidColor;

  @override
  Widget build(BuildContext context) {
    if (FolioLook.of(context).floatingBars) {
      return FloatingSurface(radius: radius, padding: padding, child: child);
    }
    final cs = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: solidColor ?? cs.surfaceContainerHigh,
        shape: radius == null
            ? StadiumBorder(side: AppStroke.side(cs))
            : AppShape.of(radius!, side: AppStroke.side(cs)),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
