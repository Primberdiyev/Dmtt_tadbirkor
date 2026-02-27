// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class L10nUz extends L10n {
  L10nUz([String locale = 'uz']) : super(locale);

  @override
  String get main => 'Asosiy';

  @override
  String get order => 'Buyurtma';

  @override
  String get cart => 'Savat';

  @override
  String get profile => 'Hisob';

  @override
  String get recipe => 'Taomnoma';

  @override
  String get attendance => 'Davomat';
}
