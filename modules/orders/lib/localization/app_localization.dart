import 'package:flutter/material.dart';
import 'localization.dart';

extension AppLocalization on BuildContext {
  L10n get locale => L10n.of(this);
}
