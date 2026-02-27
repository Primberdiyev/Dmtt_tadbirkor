import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AttendanceTimeReport extends StatefulWidget {
  const AttendanceTimeReport({
    super.key,
    required this.isActive,
  });
  final bool isActive;

  @override
  State<AttendanceTimeReport> createState() => _AttendanceReportState();
}

class _AttendanceReportState extends State<AttendanceTimeReport> {
  String getHeaderText(
    BuildContext context,
    int hour,
    int minutes,
  ) {
    final locale = context.locale;
    final totalMinutes = hour * 60 + minutes;
    final start = 8 * 60 + 30;

    if (!widget.isActive) {
      if (totalMinutes < start) {
        return locale.timeNotStarted;
      } else {
        return locale.timeEnded;
      }
    }

    return locale.timeStarted;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.locale;
    final textStyles = theme.textStyles;
    final now = DateTime.now();
    final headerText = getHeaderText(
      context,
      now.hour,
      now.minute,
    );
    return Container(
      margin: EdgeInsets.only(
        top: 30,
        right: 20,
      ),
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: colors.backgroundColors.attendanceTimeReport,
      ),
      child: Column(
        children: [
          Text(
            headerText,
            style: textStyles.body.sbLBody16.copyWith(
              color: colors.textColors.attendanceTimeReport,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              locale.attendanceTime,
              textAlign: TextAlign.center,
            ),
          ),
          BlocBuilder<AttendanceBloc, AttendanceState>(
            buildWhen: (previous, current) =>
                previous.remainingTime != current.remainingTime,
            builder: (context, state) {
              if (state.remainingTime > Duration.zero && widget.isActive) {
                final remainingTime =
                    Formatter.formatDuration(state.remainingTime);

                return Text(
                  "${locale.untilEnd} $remainingTime",
                  style: textStyles.body.mLBody16.copyWith(
                    color: colors.textColors.attendanceTimeReport,
                  ),
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
