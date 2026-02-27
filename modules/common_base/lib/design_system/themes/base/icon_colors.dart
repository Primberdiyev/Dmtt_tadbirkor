import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

abstract class IconColors {
  const IconColors();
  Color get walletColor => DmttThemeColors.jonquilYellow;
  Color get graphColor => DmttThemeColors.primary500;
  Color get arrowBackIcon;
  Color get loaderColor => DmttThemeColors.primary500;
}
