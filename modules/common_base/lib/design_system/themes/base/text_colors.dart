import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

abstract class TextColors {
  Color get whiteTextColor => DmttThemeColors.white;

  Color get productDetailColor;

  Color get hintTextColor;

  Color get filterCategorySelected;

  Color get filterCategoryUnSelected;

  Color get categoryColor;

  Color get rejectedColor => DmttThemeColors.red;

  Color get attendanceTimeReport;

  Color get blackText => DmttThemeColors.black;

  Color get transparent => DmttThemeColors.appTransparent;
}
