import 'package:attendance/localization/generated/localization.dart';
import 'package:flutter/material.dart';

extension AppLocalization on BuildContext {
  L10n get locale => L10n.of(this);
}
