import 'package:common_base/common_base.dart';

class AttendanceReportUseCaseParams extends Equatable {
  const AttendanceReportUseCaseParams({required this.dateTime});
  final String dateTime;

  @override
  List<Object?> get props => [dateTime];
}
