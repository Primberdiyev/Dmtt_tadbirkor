// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class L10nUz extends L10n {
  L10nUz([String locale = 'uz']) : super(locale);

  @override
  String get appName => 'Bolajon Taminoti';

  @override
  String get welcome => 'Xush kelibsiz! 👋';

  @override
  String get auth => 'auth';

  @override
  String get aboutDMTT => 'MyDMTT - Davlat maktabgacha ta\'lim muassasalariga oziq-ovqat yetkazib berish tizimi';

  @override
  String get order => 'Buyurtma berish';

  @override
  String get easyManage => 'Oson boshqaruv';

  @override
  String get fastDelivery => 'Tez Yetkazish';

  @override
  String get easyManageInfo => 'Omboringizdagi mahsulotlar qoldig’i va narxi, shartnomalarni o’zingizga qulay ravishda kuzatib boring';

  @override
  String get fastDeliveryInfo => 'Ta’minotchilar, idoralar va maktabgacha ta’lim muassasalari o’rtasidagi o’zaro aloqa tufayli mahsulotlarni tez qabul qilib oling';

  @override
  String get orderInfo => 'O’z ta’minotchilaringizga siz uchun kerak bo’lgan oziq-ovqat mahsulotlarini zarur vaqtda buyurtma bering';

  @override
  String get next => 'Keyingisi';

  @override
  String get letsGo => 'Qani Kettik';

  @override
  String get login => 'Hisobga Kirish';

  @override
  String get continueWithFacebook => 'Facebook bilan davom etish';

  @override
  String get continueWithGoogle => 'Google bilan davom etish';

  @override
  String get continueWithApple => 'Apple bilan davom etish';

  @override
  String get continueWithUsername => 'Foydalanuvchi nomi bilan davom etish';

  @override
  String get or => 'yoki';

  @override
  String get signInTitle => 'Hisobingizga kiring';

  @override
  String get username => 'Foydalanuvchi nomi';

  @override
  String get password => 'Xavfsizlik paroli';

  @override
  String get rememberMe => 'Meni eslab qol';

  @override
  String get signIn => 'Kirish';

  @override
  String get continueWithBelow => 'yoki quyidagilar bilan davom eting';

  @override
  String get noInternet => 'Internet Mavjud emas';

  @override
  String get internetInfo => 'Sizda internet bo\'yicha muammo bo\'lishi mumkun. Iltimos, Internetga ulanganingizni tekshirib qaytadan urinib ko\'ring';

  @override
  String get retry => 'Qayta urunib ko\'rish';
}
