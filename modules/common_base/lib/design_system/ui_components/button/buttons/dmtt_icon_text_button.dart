import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DmttIconTextButton extends BaseButton {
  const DmttIconTextButton({
    super.key,
    required super.onPressed,
    required super.buttonColor,
    required super.foregroundColor,
    super.borderRadius = 16,
    super.horizontalPadding = 16,
    super.verticalPadding = 18,
    super.borderColor,
    super.disabledColor,
    super.overlayColor,
    required this.leftIcon,
    required this.rightIcon,
    required this.spacing,
    required this.text,
    super.height = 58,
    super.width = double.infinity,
  });
  final Widget leftIcon;
  final Widget rightIcon;
  final Text text;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return buildChild(
      context,
      Row(
        children: [
          Padding(
            padding: EdgeInsets.only(right: spacing),
            child: leftIcon,
          ),
          text,
          Padding(
            padding: EdgeInsets.only(left: spacing),
            child: rightIcon,
          ),
        ],
      ),
    );
  }
}
