import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DmttLoginButton extends BaseButton {
  const DmttLoginButton({
    super.key,
    required super.onPressed,
    this.text,
    this.icon,
    super.foregroundColor,
    super.borderRadius = 16,
    super.horizontalPadding = 16,
    super.verticalPadding = 18,
    super.borderColor,
    super.disabledColor,
    super.overlayColor,
    super.height = 58,
    super.elevation = 0,
    super.isLoading,
    super.width = double.infinity,
    super.borderWith,
    this.spacing,
    required super.buttonColor,
  });
  final Text? text;
  final Widget? icon;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    return buildChild(
      context,
      Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? Icon(null),
          SizedBox(width: spacing),
          text ?? Text(""),
        ],
      ),
    );
  }
}
