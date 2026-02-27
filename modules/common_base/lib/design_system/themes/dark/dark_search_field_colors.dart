import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkSearchFieldColors extends SearchFieldColors {
  @override
  Color get bgActive => DmttThemeColors.primary500.withValues(
        alpha: 0.08,
      );

  @override
  Color get bgDisable => DmttThemeColors.dark2;

  @override
  Color get bgNotActive => DmttThemeColors.dark2;

  @override
  Color get borderActive => DmttThemeColors.primary500;

  @override
  Color get borderDisable => DmttThemeColors.transparent;

  @override
  Color get borderNotActive => DmttThemeColors.appTransparent;

  @override
  Color get sfxIconActive => DmttThemeColors.primary500;

  @override
  Color get sfxIconDisable => DmttThemeColors.greyScale600;

  @override
  Color get sfxIconNotActive => DmttThemeColors.greyScale600;

  @override
  Color get prefixIcon => DmttThemeColors.primary500;
}
