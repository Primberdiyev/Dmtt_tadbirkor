import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkTextColors extends TextColors {
  @override
  Color get productDetailColor => DmttThemeColors.greyScale300;

  @override
  Color get hintTextColor => DmttThemeColors.greyScale600;

  @override
  Color get filterCategorySelected => DmttThemeColors.white;

  @override
  Color get filterCategoryUnSelected => DmttThemeColors.primary500;

  @override
  Color get categoryColor => DmttThemeColors.white;

  @override
  Color get attendanceTimeReport => DmttThemeColors.amber;
}
