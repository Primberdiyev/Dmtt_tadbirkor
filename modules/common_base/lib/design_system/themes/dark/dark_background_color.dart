import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkBackgroundColor extends BackgroundColors {
  @override
  Color get scaffoldColor => DmttThemeColors.dark1;

  @override
  Color get productBackgroundColor => DmttThemeColors.greyScale200;

  @override
  Color get orderItemColor => DmttThemeColors.dark2;

  @override
  Color get topProductBacground => DmttThemeColors.dark2;

  @override
  Color get attendanceCount => DmttThemeColors.blueBerrya.withValues();

  @override
  Color get attendanceWarning => DmttThemeColors.bgBlue;

  @override
  Color get attendanceTimeReport => DmttThemeColors.peachPuff;
  @override
  Color get enterAttendanceActive =>
      DmttThemeColors.green.withValues(alpha: 0.3);

  @override
  Color get enterAttendanceNotActive =>
      DmttThemeColors.greyScale400.withValues(alpha: 0.4);

  @override
  Color get cancelButton => DmttThemeColors.bgYellow;
}
