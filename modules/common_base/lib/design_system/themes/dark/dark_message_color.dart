import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DarkMessageColor implements MessagesColors {
  @override
  Color get customerbgMessage => DmttThemeColors.dark3;

  @override
  Color get minebgMessage => DmttThemeColors.primary500;
}
