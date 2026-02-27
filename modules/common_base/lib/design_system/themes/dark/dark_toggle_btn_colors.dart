import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkToggleBtnColors extends ToggleBtnColors {
  @override
  Color get tgEnableBg => DmttThemeColors.primary500;

  @override
  Color get tglDisableBg => DmttThemeColors.dark3;
}
