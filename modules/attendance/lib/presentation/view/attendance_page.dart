import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:profile/profile.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final ScrollController _scrollController = ScrollController();
  final now = DateTime.now();

  @override
  void initState() {
    super.initState();
    final target = DateTime(now.year, now.month, now.day, 10, 0);
    context.read<AttendanceBloc>().add(StartCountDownEvent(targetTime: target));
    context
        .read<AttendanceBloc>()
        .add(GetDailyAttendanceEvent(dateTime: DateTime.now()));
  }

  bool _isAttendanceTimeActive(DateTime checkTime) {
    final startTime =
        DateTime(checkTime.year, checkTime.month, checkTime.day, 8, 30);
    final endTime =
        DateTime(checkTime.year, checkTime.month, checkTime.day, 10, 0);

    final isToday = _isSameDay(checkTime, DateTime.now());

    final isWeekend = checkTime.weekday == DateTime.saturday ||
        checkTime.weekday == DateTime.sunday;

    if (isWeekend) return false;

    return isToday &&
        (checkTime.isAfter(startTime) ||
            checkTime.isAtSameMomentAs(startTime)) &&
        checkTime.isBefore(endTime);
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        top: 36,
      ),
      child: Column(
        children: [
          AttendanceHeader(),
          const SizedBox(height: 15),
          AttendanceCalendar(
            function: (date) {
              context
                  .read<AttendanceBloc>()
                  .add(GetDailyAttendanceEvent(dateTime: date));
            },
            controller: _scrollController,
          ),
          Expanded(
            child: BlocConsumer<AttendanceBloc, AttendanceState>(
              listenWhen: (previous, current) =>
                  previous.enterAttendanceStatus !=
                  current.enterAttendanceStatus,
              listener: (context, state) {
                if (state.enterAttendanceStatus.isError ||
                    state.attendanceStatus.isError) {
                  return AppSnackBarService.showText(
                    context,
                    state.error?.message,
                  );
                }
                if (state.enterAttendanceStatus.isSuccess) {
                  return AppSnackBarService.showText(
                    context,
                    locale.attendanceSuccess,
                  );
                }
              },
              buildWhen: (previous, current) =>
                  (previous.selectedDate != current.selectedDate) ||
                  (previous.attendanceReport != current.attendanceReport) ||
                  (previous.attendanceStatus != current.attendanceStatus) ||
                  (previous.enterAttendanceStatus !=
                      current.enterAttendanceStatus),
              builder: (context, state) {
                final isTimeActive = _isAttendanceTimeActive(DateTime.now());

                final isEnterAttendanceActive =
                    isTimeActive && state.attendanceReport == null;

                if (state.attendanceStatus.isSuccess) {
                  return BlocBuilder<ProfileBloc, ProfileState>(
                    buildWhen: (previous, current) =>
                        previous.user != current.user,
                    builder: (context, profileState) {
                      final hasShortGroup =
                          profileState.user?.hasShortGroup ?? false;
                      final hasEmployee =
                          profileState.user?.hasEmployeeAttendance ?? false;
                      return ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.zero,
                        children: [
                          AttendanceCount(
                            attendanceCount: state.attendanceCount ?? 0,
                            hasShortGroup: hasShortGroup,
                            shortGroupAttendanceCount:
                                state.attendanceReport?.shortGroupChildCount ??
                                    0,
                            employeeCount:
                                state.attendanceReport?.employeeCount ?? 0,
                            hasEmployeeCount: hasEmployee,
                          ),
                          const WarningText(),
                          AttendanceTimeReport(
                            isActive: isEnterAttendanceActive,
                          ),
                          EnterAttendance(
                            isLoading: state.enterAttendanceStatus.isLoading,
                            isActive: isEnterAttendanceActive,
                            hasShortGroup: hasShortGroup,
                            hasEmployee: hasEmployee,
                          ),
                        ],
                      );
                    },
                  );
                }
                return const ShowLoader();
              },
            ),
          ),
        ],
      ),
    );
  }
}
