import 'package:attendance/attendance.dart';

abstract class AttendanceRepository {
  Future<AttendanceEntity?> getDailyAttendance(
    AttendanceReportUseCaseParams params,
  );

  Future<AttendanceCountEntity> enterAttendance(AttendanceUseCaseParams params);
}
