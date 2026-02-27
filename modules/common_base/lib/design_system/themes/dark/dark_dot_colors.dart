import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkDotColors extends DotColors {
  @override
  Color get notActiveDotColor => DmttThemeColors.dark3;

  @override
  Color get activeDotColor => DmttThemeColors.jungleGreen;
}
