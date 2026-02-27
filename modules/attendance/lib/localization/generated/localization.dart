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

  /// No description provided for @monday.
  ///
  /// In uz, this message translates to:
  /// **'DUSH'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In uz, this message translates to:
  /// **'SESH'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In uz, this message translates to:
  /// **'CHOR'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In uz, this message translates to:
  /// **'PAY'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In uz, this message translates to:
  /// **'JUM'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In uz, this message translates to:
  /// **'SHAN'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In uz, this message translates to:
  /// **'YAK'**
  String get sunday;

  /// No description provided for @january.
  ///
  /// In uz, this message translates to:
  /// **'YAN'**
  String get january;

  /// No description provided for @february.
  ///
  /// In uz, this message translates to:
  /// **'FEV'**
  String get february;

  /// No description provided for @march.
  ///
  /// In uz, this message translates to:
  /// **'MAR'**
  String get march;

  /// No description provided for @april.
  ///
  /// In uz, this message translates to:
  /// **'APR'**
  String get april;

  /// No description provided for @may.
  ///
  /// In uz, this message translates to:
  /// **'MAY'**
  String get may;

  /// No description provided for @june.
  ///
  /// In uz, this message translates to:
  /// **'IYUN'**
  String get june;

  /// No description provided for @july.
  ///
  /// In uz, this message translates to:
  /// **'IYUL'**
  String get july;

  /// No description provided for @august.
  ///
  /// In uz, this message translates to:
  /// **'AVG'**
  String get august;

  /// No description provided for @september.
  ///
  /// In uz, this message translates to:
  /// **'SEN'**
  String get september;

  /// No description provided for @october.
  ///
  /// In uz, this message translates to:
  /// **'OKT'**
  String get october;

  /// No description provided for @november.
  ///
  /// In uz, this message translates to:
  /// **'NOY'**
  String get november;

  /// No description provided for @december.
  ///
  /// In uz, this message translates to:
  /// **'DEK'**
  String get december;

  /// No description provided for @attendance.
  ///
  /// In uz, this message translates to:
  /// **'Davomat'**
  String get attendance;

  /// No description provided for @attendanceWarning.
  ///
  /// In uz, this message translates to:
  /// **'Davomatni o\'z vaqtida yuklang. Agar o\'z vaqtida yuklashdan xavotir olsangiz, bog\'chaning jami tarbiyalanuvchilar sonini standart davomati bo\'limida kiriting. Standart davomat sizning jami davomatingizni anglatadi.'**
  String get attendanceWarning;

  /// No description provided for @timeStarted.
  ///
  /// In uz, this message translates to:
  /// **'Davomat kiritish vaqti boshlandi'**
  String get timeStarted;

  /// No description provided for @timeEnded.
  ///
  /// In uz, this message translates to:
  /// **'Davomat vaqti tugadi'**
  String get timeEnded;

  /// No description provided for @timeNotStarted.
  ///
  /// In uz, this message translates to:
  /// **'Davomat kiritish vaqt kelmagan'**
  String get timeNotStarted;

  /// No description provided for @attendanceTime.
  ///
  /// In uz, this message translates to:
  /// **'⏰ 8:30 - 10:00 orasida kiritilishi lozim'**
  String get attendanceTime;

  /// No description provided for @untilEnd.
  ///
  /// In uz, this message translates to:
  /// **'Tugashigacha qoldi: '**
  String get untilEnd;

  /// No description provided for @enterAttendance.
  ///
  /// In uz, this message translates to:
  /// **'Davomat kiritish'**
  String get enterAttendance;

  /// No description provided for @childrenCount.
  ///
  /// In uz, this message translates to:
  /// **'Bolalar soni'**
  String get childrenCount;

  /// No description provided for @send.
  ///
  /// In uz, this message translates to:
  /// **'Jo\'natish'**
  String get send;

  /// No description provided for @notAttendanceTime.
  ///
  /// In uz, this message translates to:
  /// **'Hozir davomat vaqti emas'**
  String get notAttendanceTime;

  /// No description provided for @attendanceSuccess.
  ///
  /// In uz, this message translates to:
  /// **'Davomat muvofaqiyatli yuborildi'**
  String get attendanceSuccess;

  /// No description provided for @shortGroupCount.
  ///
  /// In uz, this message translates to:
  /// **'Bolalar soni (qisqa guruh)'**
  String get shortGroupCount;

  /// No description provided for @enterChildrenCount.
  ///
  /// In uz, this message translates to:
  /// **'Iltimos, Kreakli maydonlarni to\'ldiring'**
  String get enterChildrenCount;

  /// No description provided for @enterEmployeeCount.
  ///
  /// In uz, this message translates to:
  /// **'Xodimlar soni'**
  String get enterEmployeeCount;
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
