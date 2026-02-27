import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightMessageColors implements MessagesColors {
  @override
  Color get customerbgMessage => DmttThemeColors.greyScale100;

  @override
  Color get minebgMessage => DmttThemeColors.primary500;
}
