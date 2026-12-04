import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../core/design_tokens.dart';
import '../core/elevation.dart';
import '../core/folio_look.dart';

/// 悬浮面板：一张浮在内容上方的纸——当前主题的实色纸面 + 细线描边 +
/// 浮层工具条阴影。用于悬浮底栏、阅读器工具栏与问 AI 输入框。
///
/// [radius] 为 null 时是胶囊形（两端全圆）。[frosted] 时纸面半透明并模糊背后
/// 的内容，用于阅读器底栏这类要透出正文的栏。
class FloatingSurface extends StatelessWidget {
  const FloatingSurface({
    super.key,
    required this.child,
    this.radius,
    this.padding = EdgeInsets.zero,
    this.frosted = false,
  });

  final Widget child;
  final double? radius;
  final EdgeInsetsGeometry padding;
  final bool frosted;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final OutlinedBorder shape = radius == null
        ? StadiumBorder(side: AppStroke.side(cs))
        : AppShape.of(radius!, side: AppStroke.side(cs));
    final content = Padding(padding: padding, child: child);
    if (!frosted) {
      return DecoratedBox(
        decoration: ShapeDecoration(
          color: cs.surfaceContainerLowest,
          shape: shape,
          shadows: AppShadows.bar,
        ),
        child: content,
      );
    }
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: ShapeDecoration(shape: shape, shadows: AppShadows.bar),
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(
            sigmaX: 4,
            sigmaY: 4,
            tileMode: TileMode.mirror,
          ),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: cs.surfaceContainerLowest.withValues(
                alpha: dark ? .45 : .5,
              ),
              shape: shape,
            ),
            child: content,
          ),
        ),
      ),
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
    this.frosted = false,
  });

  final Widget child;
  final double? radius;
  final EdgeInsetsGeometry padding;
  final Color? solidColor;
  final bool frosted;

  @override
  Widget build(BuildContext context) {
    if (FolioLook.of(context).floatingBars) {
      return FloatingSurface(
        radius: radius,
        padding: padding,
        frosted: frosted,
        child: child,
      );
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
