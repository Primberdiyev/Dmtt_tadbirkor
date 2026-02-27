import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightTextColors extends TextColors {
  @override
  Color get productDetailColor => DmttThemeColors.greyScale700;

  @override
  Color get hintTextColor => DmttThemeColors.greyScale400;

  @override
  Color get filterCategorySelected => DmttThemeColors.white;

  @override
  Color get filterCategoryUnSelected => DmttThemeColors.primary500;

  @override
  Color get categoryColor => DmttThemeColors.greyScale900;

  @override
  Color get attendanceTimeReport => DmttThemeColors.amber;
}
