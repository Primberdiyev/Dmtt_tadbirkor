// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class L10nUz extends L10n {
  L10nUz([String locale = 'uz']) : super(locale);

  @override
  String get monday => 'DUSH';

  @override
  String get tuesday => 'SESH';

  @override
  String get wednesday => 'CHOR';

  @override
  String get thursday => 'PAY';

  @override
  String get friday => 'JUM';

  @override
  String get saturday => 'SHAN';

  @override
  String get sunday => 'YAK';

  @override
  String get january => 'YAN';

  @override
  String get february => 'FEV';

  @override
  String get march => 'MAR';

  @override
  String get april => 'APR';

  @override
  String get may => 'MAY';

  @override
  String get june => 'IYUN';

  @override
  String get july => 'IYUL';

  @override
  String get august => 'AVG';

  @override
  String get september => 'SEN';

  @override
  String get october => 'OKT';

  @override
  String get november => 'NOY';

  @override
  String get december => 'DEK';

  @override
  String get attendance => 'Davomat';

  @override
  String get attendanceWarning => 'Davomatni o\'z vaqtida yuklang. Agar o\'z vaqtida yuklashdan xavotir olsangiz, bog\'chaning jami tarbiyalanuvchilar sonini standart davomati bo\'limida kiriting. Standart davomat sizning jami davomatingizni anglatadi.';

  @override
  String get timeStarted => 'Davomat kiritish vaqti boshlandi';

  @override
  String get timeEnded => 'Davomat vaqti tugadi';

  @override
  String get timeNotStarted => 'Davomat kiritish vaqt kelmagan';

  @override
  String get attendanceTime => '⏰ 8:30 - 10:00 orasida kiritilishi lozim';

  @override
  String get untilEnd => 'Tugashigacha qoldi: ';

  @override
  String get enterAttendance => 'Davomat kiritish';

  @override
  String get childrenCount => 'Bolalar soni';

  @override
  String get send => 'Jo\'natish';

  @override
  String get notAttendanceTime => 'Hozir davomat vaqti emas';

  @override
  String get attendanceSuccess => 'Davomat muvofaqiyatli yuborildi';

  @override
  String get shortGroupCount => 'Bolalar soni (qisqa guruh)';

  @override
  String get enterChildrenCount => 'Iltimos, Kreakli maydonlarni to\'ldiring';

  @override
  String get enterEmployeeCount => 'Xodimlar soni';
}
