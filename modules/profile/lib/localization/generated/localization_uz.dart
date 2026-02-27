// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class L10nUz extends L10n {
  L10nUz([String locale = 'uz']) : super(locale);

  @override
  String get profile => 'Hisob';

  @override
  String get investments => 'Investitsiyalar';

  @override
  String get electronicControl => 'Elektron nazorat (Vazirlik)';

  @override
  String get productCertificates => 'Mahsulot sertifikatlari';

  @override
  String get notifications => 'Bildirishnomalar';

  @override
  String get security => 'Xavfsizlik';

  @override
  String get applicationLanguage => 'Ilova tili';

  @override
  String get nightMode => 'Tungi rejim';

  @override
  String get logOut => 'Chiqish';

  @override
  String get uzbekLanguage => 'O’zbek (Lat)';

  @override
  String get leaveApp => 'Ilovani tark etmoqchimisiz?';

  @override
  String get no => 'Yo\'q';

  @override
  String get yes => 'Ha';

  @override
  String get uz => 'UZ';

  @override
  String get update => 'Yangilash';

  @override
  String get dataUpdated => 'Ma\'lumot yangilandi';
}
