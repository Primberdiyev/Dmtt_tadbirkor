import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WSocialButtons extends StatelessWidget {
  const WSocialButtons({
    required this.icon,
    required this.onTap,
    super.key,
  });
  final VoidCallback onTap;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return DmttIconButton(
      height: 60.h,
      width: 88.w,
      elevation: 0,
      onPressed: onTap,
      borderColor: colors.button.primaryBorder,
      buttonColor: colors.button.bgQuaternary,
      icon: icon,
    );
  }
}
