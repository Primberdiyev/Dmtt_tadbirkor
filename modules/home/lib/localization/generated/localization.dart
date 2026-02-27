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

  /// No description provided for @defaultUser.
  ///
  /// In uz, this message translates to:
  /// **'Akramjon Usmonov'**
  String get defaultUser;

  /// No description provided for @location.
  ///
  /// In uz, this message translates to:
  /// **'1-DMTT, Toshloq'**
  String get location;

  /// No description provided for @whatYouNeed.
  ///
  /// In uz, this message translates to:
  /// **'Sizga qaysi mahsulot kerak'**
  String get whatYouNeed;

  /// No description provided for @news.
  ///
  /// In uz, this message translates to:
  /// **'Yangiliklar 🔥'**
  String get news;

  /// No description provided for @all.
  ///
  /// In uz, this message translates to:
  /// **'Hammasi'**
  String get all;

  /// No description provided for @friday.
  ///
  /// In uz, this message translates to:
  /// **'JUMA'**
  String get friday;

  /// No description provided for @lastDayToOrder.
  ///
  /// In uz, this message translates to:
  /// **'Buyurtma berishni oxirgi kuni'**
  String get lastDayToOrder;

  /// No description provided for @vegetables.
  ///
  /// In uz, this message translates to:
  /// **'Sabzavot'**
  String get vegetables;

  /// No description provided for @flourProducts.
  ///
  /// In uz, this message translates to:
  /// **'Un mahs..'**
  String get flourProducts;

  /// No description provided for @grains.
  ///
  /// In uz, this message translates to:
  /// **'Yormalar'**
  String get grains;

  /// No description provided for @meat.
  ///
  /// In uz, this message translates to:
  /// **'Go‘sht'**
  String get meat;

  /// No description provided for @confectionery.
  ///
  /// In uz, this message translates to:
  /// **'Qandolat'**
  String get confectionery;

  /// No description provided for @dairyProducts.
  ///
  /// In uz, this message translates to:
  /// **'Sut mahs..'**
  String get dairyProducts;

  /// No description provided for @fruits.
  ///
  /// In uz, this message translates to:
  /// **'Mevalar'**
  String get fruits;

  /// No description provided for @others.
  ///
  /// In uz, this message translates to:
  /// **'Boshqa'**
  String get others;

  /// No description provided for @frequentOrders.
  ///
  /// In uz, this message translates to:
  /// **'Tez-Tez buyurtma qilasiz 😍'**
  String get frequentOrders;

  /// No description provided for @filterAll.
  ///
  /// In uz, this message translates to:
  /// **'✅ Barchasi'**
  String get filterAll;

  /// No description provided for @filterVegetables.
  ///
  /// In uz, this message translates to:
  /// **'🫑 Sabzavot'**
  String get filterVegetables;

  /// No description provided for @filterFlourProducts.
  ///
  /// In uz, this message translates to:
  /// **'🍞 Un mahs..'**
  String get filterFlourProducts;

  /// No description provided for @whiteCabbage.
  ///
  /// In uz, this message translates to:
  /// **'Oq boshli karam'**
  String get whiteCabbage;

  /// No description provided for @milk.
  ///
  /// In uz, this message translates to:
  /// **'Sut'**
  String get milk;

  /// No description provided for @frozenBeef.
  ///
  /// In uz, this message translates to:
  /// **'Muzatilgan mol go’shti'**
  String get frozenBeef;

  /// No description provided for @bread.
  ///
  /// In uz, this message translates to:
  /// **'Non'**
  String get bread;

  /// No description provided for @tomato.
  ///
  /// In uz, this message translates to:
  /// **'Pomidor'**
  String get tomato;

  /// No description provided for @naturalHoney.
  ///
  /// In uz, this message translates to:
  /// **'Tabiiy asal'**
  String get naturalHoney;

  /// No description provided for @cabbage.
  ///
  /// In uz, this message translates to:
  /// **'Oq boshli karam'**
  String get cabbage;

  /// No description provided for @companyName.
  ///
  /// In uz, this message translates to:
  /// **'Bolajon Taminoti MCHJ'**
  String get companyName;

  /// No description provided for @businessCompany.
  ///
  /// In uz, this message translates to:
  /// **'Busness Company MCHJ'**
  String get businessCompany;

  /// No description provided for @lazzatTotliNemat.
  ///
  /// In uz, this message translates to:
  /// **'Lazzat Totli Nemat MCHJ'**
  String get lazzatTotliNemat;

  /// No description provided for @kg.
  ///
  /// In uz, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @soum.
  ///
  /// In uz, this message translates to:
  /// **'so\'m'**
  String get soum;

  /// No description provided for @products.
  ///
  /// In uz, this message translates to:
  /// **'Mahsulotlar 👌'**
  String get products;

  /// No description provided for @unknown.
  ///
  /// In uz, this message translates to:
  /// **' unknown '**
  String get unknown;

  /// No description provided for @dmtt.
  ///
  /// In uz, this message translates to:
  /// **'DMTT'**
  String get dmtt;

  /// No description provided for @noData.
  ///
  /// In uz, this message translates to:
  /// **'Ma\'lumot topilmadi'**
  String get noData;

  /// No description provided for @productText.
  ///
  /// In uz, this message translates to:
  /// **'Mahsulotlar'**
  String get productText;

  /// No description provided for @noProduct.
  ///
  /// In uz, this message translates to:
  /// **'Hozirda sizda hech qanday tanlangan mahsulotlar mavjud emas'**
  String get noProduct;

  /// No description provided for @enterAmount.
  ///
  /// In uz, this message translates to:
  /// **'Miqdorni kiriting'**
  String get enterAmount;

  /// No description provided for @ok.
  ///
  /// In uz, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cart.
  ///
  /// In uz, this message translates to:
  /// **'Savat'**
  String get cart;

  /// No description provided for @order.
  ///
  /// In uz, this message translates to:
  /// **'Buyurtma berish'**
  String get order;

  /// No description provided for @selectDate.
  ///
  /// In uz, this message translates to:
  /// **'Sanani tanlang'**
  String get selectDate;

  /// No description provided for @cancel.
  ///
  /// In uz, this message translates to:
  /// **'Bekor qilish'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In uz, this message translates to:
  /// **'Tasdiqlash'**
  String get confirm;

  /// No description provided for @dateFormat.
  ///
  /// In uz, this message translates to:
  /// **'dd/mm/yyyy'**
  String get dateFormat;

  /// No description provided for @congrats.
  ///
  /// In uz, this message translates to:
  /// **'Tabriklaymiz'**
  String get congrats;

  /// No description provided for @orderSent.
  ///
  /// In uz, this message translates to:
  /// **'Siz ___-sonli buyurtmangiz muvaffaqiyatli jo’natildi'**
  String get orderSent;

  /// No description provided for @enterDate.
  ///
  /// In uz, this message translates to:
  /// **'Sana kiriting'**
  String get enterDate;

  /// No description provided for @invalidDateFormat.
  ///
  /// In uz, this message translates to:
  /// **'Sana xato kiritildi!'**
  String get invalidDateFormat;

  /// No description provided for @dateCannotBePast.
  ///
  /// In uz, this message translates to:
  /// **'Notog\'ri sana kiritildi'**
  String get dateCannotBePast;

  /// No description provided for @invalidDate.
  ///
  /// In uz, this message translates to:
  /// **'Xato sana kiritildi'**
  String get invalidDate;

  /// No description provided for @enterValidNumber.
  ///
  /// In uz, this message translates to:
  /// **'Iltimos, 0 dan katta toʻgʻri miqdorni kiriting'**
  String get enterValidNumber;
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
