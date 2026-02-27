// ignore_for_file: always_use_package_imports
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'localization_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('uz')
  ];

  /// No description provided for @appName.
  ///
  /// In uz, this message translates to:
  /// **'Bolajon Taminoti'**
  String get appName;

  /// No description provided for @welcome.
  ///
  /// In uz, this message translates to:
  /// **'Xush kelibsiz! 👋'**
  String get welcome;

  /// No description provided for @auth.
  ///
  /// In uz, this message translates to:
  /// **'auth'**
  String get auth;

  /// No description provided for @aboutDMTT.
  ///
  /// In uz, this message translates to:
  /// **'MyDMTT - Davlat maktabgacha ta\'lim muassasalariga oziq-ovqat yetkazib berish tizimi'**
  String get aboutDMTT;

  /// No description provided for @order.
  ///
  /// In uz, this message translates to:
  /// **'Buyurtma berish'**
  String get order;

  /// No description provided for @easyManage.
  ///
  /// In uz, this message translates to:
  /// **'Oson boshqaruv'**
  String get easyManage;

  /// No description provided for @fastDelivery.
  ///
  /// In uz, this message translates to:
  /// **'Tez Yetkazish'**
  String get fastDelivery;

  /// No description provided for @easyManageInfo.
  ///
  /// In uz, this message translates to:
  /// **'Omboringizdagi mahsulotlar qoldig’i va narxi, shartnomalarni o’zingizga qulay ravishda kuzatib boring'**
  String get easyManageInfo;

  /// No description provided for @fastDeliveryInfo.
  ///
  /// In uz, this message translates to:
  /// **'Ta’minotchilar, idoralar va maktabgacha ta’lim muassasalari o’rtasidagi o’zaro aloqa tufayli mahsulotlarni tez qabul qilib oling'**
  String get fastDeliveryInfo;

  /// No description provided for @orderInfo.
  ///
  /// In uz, this message translates to:
  /// **'O’z ta’minotchilaringizga siz uchun kerak bo’lgan oziq-ovqat mahsulotlarini zarur vaqtda buyurtma bering'**
  String get orderInfo;

  /// No description provided for @next.
  ///
  /// In uz, this message translates to:
  /// **'Keyingisi'**
  String get next;

  /// No description provided for @letsGo.
  ///
  /// In uz, this message translates to:
  /// **'Qani Kettik'**
  String get letsGo;

  /// No description provided for @login.
  ///
  /// In uz, this message translates to:
  /// **'Hisobga Kirish'**
  String get login;

  /// No description provided for @continueWithFacebook.
  ///
  /// In uz, this message translates to:
  /// **'Facebook bilan davom etish'**
  String get continueWithFacebook;

  /// No description provided for @continueWithGoogle.
  ///
  /// In uz, this message translates to:
  /// **'Google bilan davom etish'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In uz, this message translates to:
  /// **'Apple bilan davom etish'**
  String get continueWithApple;

  /// No description provided for @continueWithUsername.
  ///
  /// In uz, this message translates to:
  /// **'Foydalanuvchi nomi bilan davom etish'**
  String get continueWithUsername;

  /// No description provided for @or.
  ///
  /// In uz, this message translates to:
  /// **'yoki'**
  String get or;

  /// No description provided for @signInTitle.
  ///
  /// In uz, this message translates to:
  /// **'Hisobingizga kiring'**
  String get signInTitle;

  /// No description provided for @username.
  ///
  /// In uz, this message translates to:
  /// **'Foydalanuvchi nomi'**
  String get username;

  /// No description provided for @password.
  ///
  /// In uz, this message translates to:
  /// **'Xavfsizlik paroli'**
  String get password;

  /// No description provided for @rememberMe.
  ///
  /// In uz, this message translates to:
  /// **'Meni eslab qol'**
  String get rememberMe;

  /// No description provided for @signIn.
  ///
  /// In uz, this message translates to:
  /// **'Kirish'**
  String get signIn;

  /// No description provided for @continueWithBelow.
  ///
  /// In uz, this message translates to:
  /// **'yoki quyidagilar bilan davom eting'**
  String get continueWithBelow;

  /// No description provided for @noInternet.
  ///
  /// In uz, this message translates to:
  /// **'Internet Mavjud emas'**
  String get noInternet;

  /// No description provided for @internetInfo.
  ///
  /// In uz, this message translates to:
  /// **'Sizda internet bo\'yicha muammo bo\'lishi mumkun. Iltimos, Internetga ulanganingizni tekshirib qaytadan urinib ko\'ring'**
  String get internetInfo;

  /// No description provided for @retry.
  ///
  /// In uz, this message translates to:
  /// **'Qayta urunib ko\'rish'**
  String get retry;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'uz': return L10nUz();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
