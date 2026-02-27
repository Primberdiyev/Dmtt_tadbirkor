import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightBottomBarColors implements BottomBarsColors {
  @override
  Color get activeIcon => DmttThemeColors.primary500;

  @override
  Color get notActiveIcon => DmttThemeColors.greyScale500;

  @override
  Color get background => DmttThemeColors.white;
}
