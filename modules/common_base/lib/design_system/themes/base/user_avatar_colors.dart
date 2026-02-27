import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class UserAvatarColors {
  const UserAvatarColors();

  Color get online => DmttThemeColors.primary500;

  Color get onlineBorder => DmttThemeColors.white;

  Color get offline => DmttThemeColors.greyScale400;

  Color get offlineBorder => DmttThemeColors.white;

  Color get statusViewedBorder => DmttThemeColors.greyScale300;

  List<Color> get statusIsNotViewed => DmttThemeGradientsColors.gradientBlue;
}
