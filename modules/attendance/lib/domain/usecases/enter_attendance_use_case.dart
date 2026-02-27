import 'dart:async';

import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';

class EnterAttendanceUseCase
    extends UseCase<AttendanceCountEntity, AttendanceUseCaseParams> {
  EnterAttendanceUseCase({required AttendanceRepository repository})
      : _repository = repository;

  final AttendanceRepository _repository;
  @override
  FutureOr<AttendanceCountEntity> makeRequest(params) =>
      _repository.enterAttendance(params);
}
