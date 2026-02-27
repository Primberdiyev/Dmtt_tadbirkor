import 'dart:async';

import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'attendance_event.dart';
part 'attendance_state.dart';
part 'attendance_bloc.freezed.dart';

class AttendanceBloc extends BaseBloc<AttendanceEvent, AttendanceState> {
  AttendanceBloc({
    required DailyAttendanceUseCase dailyAttendanceUseCase,
    required EnterAttendanceUseCase enterAttendanceUseCase,
  })  : _dailyAttendanceUseCase = dailyAttendanceUseCase,
        _enterAttendanceUseCase = enterAttendanceUseCase,
        super(AttendanceState.initial()) {
    on<GetDailyAttendanceEvent>(getDailyAttendance);
    on<StartCountDownEvent>(startCountDown);
    on<EnterAttendanceEvent>(enterAttendance);
  }
  final DailyAttendanceUseCase _dailyAttendanceUseCase;
  final EnterAttendanceUseCase _enterAttendanceUseCase;
  StreamSubscription<Duration>? _countdownSubscription;

  Future<void> getDailyAttendance(
    GetDailyAttendanceEvent event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(state.copyWith(attendanceStatus: Statuses.loading));

    final formattedTime = Formatter.formatDateTime(event.dateTime);
    final result = await _dailyAttendanceUseCase(
      AttendanceReportUseCaseParams(
        dateTime: formattedTime,
      ),
    );
    result.fold(
        onFailure: (f) => emit(
              state.copyWith(
                error: f,
                attendanceStatus: Statuses.error,
              ),
            ),
        onSuccess: (attendanceReport) {
          if (attendanceReport == null) {
            emit(
              state.copyWith(
                attendanceCount: 0,
                selectedDate: event.dateTime,
                attendanceStatus: Statuses.success,
                attendanceReport: null,
              ),
            );
          } else {
            emit(
              state.copyWith(
                attendanceStatus: Statuses.success,
                attendanceReport: attendanceReport,
                selectedDate: event.dateTime,
                attendanceCount: attendanceReport.morningChildCount,
              ),
            );
          }
        });
  }

  Future<void> startCountDown(
    StartCountDownEvent event,
    Emitter<AttendanceState> emit,
  ) async {
    final now = DateTime.now();
    if (now.isAfter(event.targetTime)) {
      emit(state.copyWith(remainingTime: Duration.zero));
      return;
    }
    final stream = Stream.periodic(const Duration(seconds: 1), (_) {
      final remaining = event.targetTime.difference(DateTime.now());
      return remaining.isNegative ? Duration.zero : remaining;
    });

    await emit.forEach<Duration>(
      stream,
      onData: (remaining) => state.copyWith(
        remainingTime: remaining,
      ),
    );
  }

  Future<void> enterAttendance(
      EnterAttendanceEvent event, Emitter<AttendanceState> emit) async {
    emit(state.copyWith(enterAttendanceStatus: Statuses.loading));
    final result = await _enterAttendanceUseCase(
      AttendanceUseCaseParams(
        morningChildCount: event.morningChildCount,
        shortGroupChildCount: event.shortGroupChildCount,
        employeeCount: event.employeeCount,
      ),
    );
    result.fold(
        onFailure: (e) => emit(
              state.copyWith(
                error: e,
                enterAttendanceStatus: Statuses.error,
              ),
            ),
        onSuccess: (_) {
          final placeholderReport = AttendanceEntity.initial(
            shortGroupChildCount: event.shortGroupChildCount,
            morningChildCount: event.morningChildCount,
            employeeCount: event.employeeCount,
          );

          emit(
            state.copyWith(
              enterAttendanceStatus: Statuses.success,
              attendanceCount: event.morningChildCount ?? 0,
              attendanceReport: placeholderReport,
            ),
          );
        });
  }

  @override
  Future<void> close() {
    _countdownSubscription?.cancel();
    return super.close();
  }
}
