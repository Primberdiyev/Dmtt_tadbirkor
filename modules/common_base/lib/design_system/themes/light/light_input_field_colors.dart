import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightInputFieldColors extends InputFieldColors {
  @override
  Color get bgActive => DmttThemeColors.primary500.withValues(
        alpha: 0.08,
      );

  @override
  Color get bgNotActive => DmttThemeColors.greyScale50;

  @override
  Color get borderActive => DmttThemeColors.primary500;

  @override
  Color get borderNotActive => DmttThemeColors.appTransparent;

  @override
  Color get iconActive => DmttThemeColors.primary500;

  @override
  Color get iconEmptyField => DmttThemeColors.greyScale500;

  @override
  Color get iconNotEmptyField => DmttThemeColors.greyScale900;
}
