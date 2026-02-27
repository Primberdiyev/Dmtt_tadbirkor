import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

abstract class AttendanceRemoteDataSource {
  Future<List<AttendanceResponseDto>> getDailyAttendance(
    AttendanceReportDto params,
  );

  Future<AttendanceCountResponseDto> enterAttendance(
      AttendanceRequestDto params);
}

class AttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSource {
  AttendanceRemoteDataSourceImpl({required ApiService apiService})
      : _apiService = apiService;
  final ApiService _apiService;

  @override
  Future<List<AttendanceResponseDto>> getDailyAttendance(
    AttendanceReportDto params,
  ) async {

    final result = await _apiService.get(
      Endpoints.attendance,
      parser: ListParser<AttendanceResponseDto>((data) {
        return AttendanceResponseDto.fromJson(data);
      }),
      params: params.toJson(),
    );

    return result;
  }

  @override
  Future<AttendanceCountResponseDto> enterAttendance(
      AttendanceRequestDto params) async {

    final response = await _apiService.post(
      Endpoints.attendance,
      parser: ObjectParser(AttendanceCountResponseDto.fromJson),
      body: params.toJson(),
    );

    return response;
  }
}
