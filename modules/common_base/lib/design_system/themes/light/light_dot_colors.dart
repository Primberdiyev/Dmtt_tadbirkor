import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightDotColors extends DotColors {
  @override
  Color get notActiveDotColor => DmttThemeColors.greyScale300;

  @override
  Color get activeDotColor => DmttThemeColors.jungleGreen;
}
