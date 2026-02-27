// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class L10nUz extends L10n {
  L10nUz([String locale = 'uz']) : super(locale);

  @override
  String get order => 'Buyurtma';

  @override
  String get done => 'Bajarilgan';

  @override
  String get active => 'Bajarilmoqda';

  @override
  String get rejected => 'Bekor qilingan';

  @override
  String get errorOccurred => 'Xatolik yuz berdi';

  @override
  String get complain => 'Shikoyat qilish';

  @override
  String get details => 'Tafsilotlar';

  @override
  String get refused => 'Rad etilgan';

  @override
  String get productCount => 'ta mahsulot |';

  @override
  String get supplier => 'Yetkazib beruvchi';

  @override
  String get companyName => 'Toshloq Tezkor Taminot MCHJ';

  @override
  String get deliver => 'Muhammadqodir - +998 (90) 369-80-08';

  @override
  String get products => 'Mahsulotlar';

  @override
  String get empty => 'Bo\'sh';

  @override
  String get noActiveOrders => 'Ayni damda sizda faol buyurtmalar yo’q';

  @override
  String get noAcceptedOrders => 'Ayni damda sizda bajarilgan buyurtmalar yo’q';

  @override
  String get noRejectedOrders => 'Ayni damda sizda rad etilgan buyurtmalar yo’q';
}
