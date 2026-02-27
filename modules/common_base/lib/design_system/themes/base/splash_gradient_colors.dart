import 'package:common_base/design_system/themes/base/base.dart';
import 'package:flutter/material.dart';

class SplashGradientColors {
  const SplashGradientColors();
  Color get splashGradientTop => DmttThemeColors.black.withValues(alpha: 0);

  Color get splashGradientBottom =>
      DmttThemeColors.black.withValues(alpha: 0.6);
}
