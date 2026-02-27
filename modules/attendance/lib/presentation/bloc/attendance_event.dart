part of 'attendance_bloc.dart';

@immutable
abstract class AttendanceEvent {
  const AttendanceEvent();
}

class GetDailyAttendanceEvent extends AttendanceEvent {
  const GetDailyAttendanceEvent({required this.dateTime});

  final DateTime dateTime;
}

class ChangeSelectedDateEvent extends AttendanceEvent {
  const ChangeSelectedDateEvent({required this.date});

  final DateTime date;
}

class StartCountDownEvent extends AttendanceEvent {
  const StartCountDownEvent({required this.targetTime});

  final DateTime targetTime;
}

class EnterAttendanceEvent extends AttendanceEvent {
  const EnterAttendanceEvent({
    this.morningChildCount,
    this.shortGroupChildCount,
    this.employeeCount,
  });

  final int? morningChildCount;
  final int? shortGroupChildCount;
  final int? employeeCount;
}
