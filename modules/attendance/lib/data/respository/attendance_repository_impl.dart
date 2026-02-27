import 'package:attendance/attendance.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl({
    required AttendanceRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  final AttendanceRemoteDataSource _remoteDataSource;
  @override
  Future<AttendanceEntity?> getDailyAttendance(
    AttendanceReportUseCaseParams params,
  ) async {
    final attendance = await _remoteDataSource.getDailyAttendance(
      AttendanceReportDto(date: params.dateTime),
    );

    if (attendance.isEmpty) {
      return null;
    }

    return attendance.first.toEntity();
  }

  @override
  Future<AttendanceCountEntity> enterAttendance(
      AttendanceUseCaseParams params) async {
    final result = await _remoteDataSource.enterAttendance(
      AttendanceRequestDto(
        morningChildCount: params.morningChildCount ?? 0,
        shortGroupChildCount: params.shortGroupChildCount ?? 0,
        employeeCount: params.employeeCount ?? 0,
      ),
    );
    return result.toEntity();
  }
}
