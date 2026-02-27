import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DmttTextButton extends BaseButton {
  const DmttTextButton({
    super.key,
    required super.onPressed,
    required super.foregroundColor,
    super.borderRadius = 16,
    super.horizontalPadding = 16,
    super.verticalPadding = 18,
    super.borderColor,
    super.disabledColor,
    super.overlayColor,
    super.height = 58,
    super.borderWith,
    super.width = double.infinity,
    super.isLoading,
    super.elevation,
    required this.text,
    required super.buttonColor,
  });
  final Text text;
  @override

  @override
  Widget build(BuildContext context) {
    return buildChild(context, text);
  }
}
