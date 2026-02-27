import 'package:auth/auth.dart' as auth;
import 'package:action_main/action_main.dart' as main;
import 'package:flutter/material.dart';
import 'package:home/home.dart' as home;
import 'package:orders/orders.dart' as orders;
import 'package:attendance/attendance.dart' as attendance;
import 'package:profile/profile.dart' as profile;

class AppLocalizations {
  const AppLocalizations._();

  static final List<LocalizationsDelegate> delegates = [
    ...auth.L10n.localizationsDelegates,
    main.L10n.delegate,
    home.L10n.delegate,
    orders.L10n.delegate,
    attendance.L10n.delegate,
    profile.L10n.delegate,
  ];

  static const List<Locale> supportedLocales = auth.L10n.supportedLocales;
}
