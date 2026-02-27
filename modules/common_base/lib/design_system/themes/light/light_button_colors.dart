import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightButtonColors extends ButtonColors {
  @override
  Color get bgPrimary => DmttThemeColors.primary500;

  @override
  Color get bgSecondary => DmttThemeColors.primary100;

  @override
  Color get bgPlatform => DmttThemeColors.white;

  @override
  Color get bgTertiary => DmttThemeColors.dark3;

  @override
  Color get bgQuaternary => DmttThemeColors.white;

  @override
  Color get bgDisabled => DmttThemeColors.seaGreen;

  @override
  Color get borderPlatform => DmttThemeColors.greyScale200;

  @override
  Color get iconPrimary => DmttThemeColors.primary500;

  @override
  Color get iconSecondary => DmttThemeColors.white;

  @override
  Color get iconInactive => DmttThemeColors.greyScale500;

  @override
  Color get borderSecond => DmttThemeColors.greyScale300;

  @override
  Color get borderRejection => DmttThemeColors.sunsetOrange;

  @override
  Color get bgUnFocused => DmttThemeColors.white;

  @override
  Color get primaryBorder => DmttThemeColors.greyScale200;

  @override
  Color get overlay => DmttThemeColors.greyScale100;

  @override
  Color get secondaryBorder => DmttThemeColors.greyScale300;
}
