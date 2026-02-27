import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MenuTileModel {
  MenuTileModel({
    this.icon,
    this.text,
    this.rightText,
    this.suffixWidget,
    this.isShowSuffixWidget = false,
    this.onTap,
  }) : isDivider = false;
  MenuTileModel.divider()
      : icon = null,
        text = null,
        rightText = null,
        suffixWidget = null,
        isShowSuffixWidget = false,
        onTap = null,
        isDivider = true;
  final SvgGenImage? icon;
  final String? text;
  final String? rightText;
  final Widget? suffixWidget;
  final bool isShowSuffixWidget;
  final bool isDivider;
  final VoidCallback? onTap;
}
