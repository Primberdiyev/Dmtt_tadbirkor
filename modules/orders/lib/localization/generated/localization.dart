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

  /// No description provided for @order.
  ///
  /// In uz, this message translates to:
  /// **'Buyurtma'**
  String get order;

  /// No description provided for @done.
  ///
  /// In uz, this message translates to:
  /// **'Bajarilgan'**
  String get done;

  /// No description provided for @active.
  ///
  /// In uz, this message translates to:
  /// **'Bajarilmoqda'**
  String get active;

  /// No description provided for @rejected.
  ///
  /// In uz, this message translates to:
  /// **'Bekor qilingan'**
  String get rejected;

  /// No description provided for @errorOccurred.
  ///
  /// In uz, this message translates to:
  /// **'Xatolik yuz berdi'**
  String get errorOccurred;

  /// No description provided for @complain.
  ///
  /// In uz, this message translates to:
  /// **'Shikoyat qilish'**
  String get complain;

  /// No description provided for @details.
  ///
  /// In uz, this message translates to:
  /// **'Tafsilotlar'**
  String get details;

  /// No description provided for @refused.
  ///
  /// In uz, this message translates to:
  /// **'Rad etilgan'**
  String get refused;

  /// No description provided for @productCount.
  ///
  /// In uz, this message translates to:
  /// **'ta mahsulot |'**
  String get productCount;

  /// No description provided for @supplier.
  ///
  /// In uz, this message translates to:
  /// **'Yetkazib beruvchi'**
  String get supplier;

  /// No description provided for @companyName.
  ///
  /// In uz, this message translates to:
  /// **'Toshloq Tezkor Taminot MCHJ'**
  String get companyName;

  /// No description provided for @deliver.
  ///
  /// In uz, this message translates to:
  /// **'Muhammadqodir - +998 (90) 369-80-08'**
  String get deliver;

  /// No description provided for @products.
  ///
  /// In uz, this message translates to:
  /// **'Mahsulotlar'**
  String get products;

  /// No description provided for @empty.
  ///
  /// In uz, this message translates to:
  /// **'Bo\'sh'**
  String get empty;

  /// No description provided for @noActiveOrders.
  ///
  /// In uz, this message translates to:
  /// **'Ayni damda sizda faol buyurtmalar yo’q'**
  String get noActiveOrders;

  /// No description provided for @noAcceptedOrders.
  ///
  /// In uz, this message translates to:
  /// **'Ayni damda sizda bajarilgan buyurtmalar yo’q'**
  String get noAcceptedOrders;

  /// No description provided for @noRejectedOrders.
  ///
  /// In uz, this message translates to:
  /// **'Ayni damda sizda rad etilgan buyurtmalar yo’q'**
  String get noRejectedOrders;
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
