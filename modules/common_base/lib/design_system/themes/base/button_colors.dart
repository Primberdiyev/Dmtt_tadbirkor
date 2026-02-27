import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

abstract class ButtonColors {
  const ButtonColors();

  Color get bgPrimary;

  Color get bgSecondary;

  Color get bgPlatform;

  Color get borderPlatform;

  Color get bgDisabled;

  Color get iconInactive;

  Color get bgTertiary;

  Color get bgQuaternary;

  Color get iconPrimary;

  Color get iconSecondary;

  Color get borderSecond;

  Color get borderRejection;

  Color get bgUnFocused;

  Color get primaryBorder;

  Color get overlay;

  Color get secondaryBorder;

  Color get shadowColor => DmttThemeColors.dark4.withValues(alpha: 0.05);
}
