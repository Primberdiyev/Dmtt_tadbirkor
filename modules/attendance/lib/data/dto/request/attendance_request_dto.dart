import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AttendanceRequestDto {
  const AttendanceRequestDto({
    required this.morningChildCount,
    required this.shortGroupChildCount,
    required this.employeeCount,
  });

  factory AttendanceRequestDto.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRequestDtoFromJson(json);

  final int morningChildCount;
  final int shortGroupChildCount;
  final int employeeCount;

  Map<String, dynamic> toJson() => _$AttendanceRequestDtoToJson(this);
}
