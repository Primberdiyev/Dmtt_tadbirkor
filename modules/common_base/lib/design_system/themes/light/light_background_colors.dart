import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightBackgroundColors extends BackgroundColors {
  @override
  Color get scaffoldColor => DmttThemeColors.white;

  @override
  Color get productBackgroundColor => DmttThemeColors.greyScale200;

  @override
  Color get orderItemColor => DmttThemeColors.white;

  @override
  Color get topProductBacground => DmttThemeColors.greyScale200;

  @override
  Color get attendanceCount => DmttThemeColors.blueBerrya;

  @override
  Color get attendanceWarning => DmttThemeColors.blue.withValues(alpha: 0.1);

  @override
  Color get attendanceTimeReport => DmttThemeColors.peachPuff;

  @override
  Color get enterAttendanceActive =>
      DmttThemeColors.green.withValues(alpha: 0.3);

  @override
  Color get enterAttendanceNotActive =>
      DmttThemeColors.greyScale400.withValues(alpha: 0.4);

  @override
  Color get cancelButton => DmttThemeColors.primary100;
}
