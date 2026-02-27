import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AttendanceReportDto {
  const AttendanceReportDto({required this.date});

  final String date;

  Map<String, dynamic> toJson() => _$AttendanceReportDtoToJson(this);
}
