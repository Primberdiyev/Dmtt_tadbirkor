import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DmttIconButton extends BaseButton {
  const DmttIconButton({
    super.key,
    required super.onPressed,
    required this.icon,
    required super.buttonColor,
    this.buttonState = ButtonState.enabled,
    super.foregroundColor,
    super.borderRadius = 16,
    super.horizontalPadding = 16,
    super.verticalPadding = 18,
    super.borderColor,
    super.overlayColor,
    super.disabledColor,
    super.height = 58,
    super.width = 58,
    super.elevation,
  });
  final Widget icon;
  final ButtonState buttonState;

  @override
  Widget build(BuildContext context) {
    return buildChild(
      context,
      icon,
    );
  }
}
