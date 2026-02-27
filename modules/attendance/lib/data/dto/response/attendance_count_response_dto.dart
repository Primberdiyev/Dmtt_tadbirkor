import 'package:attendance/attendance.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_count_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AttendanceCountResponseDto {
  const AttendanceCountResponseDto({
    required this.id,
    required this.morningChildCount,
    required this.shortGroupChildCount,
    required this.employeeCount,
  });
  factory AttendanceCountResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AttendanceCountResponseDtoFromJson(json);

  final int id;
  final int? morningChildCount;
  final int? shortGroupChildCount;
  final int? employeeCount;

  AttendanceCountEntity toEntity() => AttendanceCountEntity(
        id: id,
        shortGroupChildCount: shortGroupChildCount ?? 0,
        morningChildCount: morningChildCount ?? 0,
      );
}
