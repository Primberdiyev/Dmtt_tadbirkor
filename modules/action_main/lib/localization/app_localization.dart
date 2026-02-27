import 'package:action_main/action_main.dart';
import 'package:flutter/material.dart';

extension AppLocalization on BuildContext {
  L10n get appLocale => L10n.of(this);
}
