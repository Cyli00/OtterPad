import 'package:flutter/material.dart';

import '../core/design_tokens.dart';

/// 一级页面的页面标题：大号标题在左，操作按钮在右。
class Masthead extends StatelessWidget {
  const Masthead({super.key, required this.title, this.trailing});

  final String title;

  /// 与标题同行、靠右的内容（云同步、设置等按钮）。
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final titleText = Text(title, style: AppType.masthead(context));
    if (trailing == null) return titleText;
    return Row(
      children: [
        Expanded(child: titleText),
        const SizedBox(width: AppSpace.x4),
        trailing!,
      ],
    );
  }
}
