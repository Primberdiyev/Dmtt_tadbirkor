import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkButtonColors extends ButtonColors {
  @override
  Color get bgPrimary => DmttThemeColors.primary500;

  @override
  Color get bgSecondary => DmttThemeColors.dark3;

  @override
  Color get bgTertiary => DmttThemeColors.dark3;

  @override
  Color get bgQuaternary => DmttThemeColors.dark2;

  @override
  Color get bgPlatform => DmttThemeColors.dark2;

  @override
  Color get bgDisabled => DmttThemeColors.seaGreen;

  @override
  Color get borderPlatform => DmttThemeColors.dark3;

  @override
  Color get iconInactive => DmttThemeColors.greyScale500;

  @override
  Color get iconPrimary => DmttThemeColors.primary500;

  @override
  Color get iconSecondary => DmttThemeColors.white;

  @override
  Color get borderRejection => DmttThemeColors.sunsetOrange;

  @override
  Color get borderSecond => DmttThemeColors.dark3;

  @override
  Color get bgUnFocused => DmttThemeColors.dark2;

  @override
  Color get primaryBorder => DmttThemeColors.dark3;

  @override
  Color get overlay => DmttThemeColors.greyScale100;

  @override
  Color get secondaryBorder => DmttThemeColors.dark3;
}
