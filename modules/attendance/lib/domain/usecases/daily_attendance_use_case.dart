import 'dart:async';

import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';

class DailyAttendanceUseCase
    extends UseCase<AttendanceEntity?, AttendanceReportUseCaseParams> {
  DailyAttendanceUseCase({required AttendanceRepository repository})
      : _repository = repository;
  final AttendanceRepository _repository;

  @override
  FutureOr<AttendanceEntity?> makeRequest(
    AttendanceReportUseCaseParams params,
  ) =>
      _repository.getDailyAttendance(params);
}
