part of 'attendance_bloc.dart';

@freezed
abstract class AttendanceState with _$AttendanceState {
  const factory AttendanceState({
    @Default(Statuses.initial) Statuses attendanceStatus,
    @Default(Statuses.initial) Statuses enterAttendanceStatus,
    Failure? error,
    DateTime? selectedDate,
    AttendanceEntity? attendanceReport,
    int? attendanceCount,
    @Default(Duration.zero) Duration remainingTime,
  }) = _AttendanceState;

  const AttendanceState._();

  factory AttendanceState.initial() => AttendanceState(
        selectedDate: DateTime.now(),
      );
}
