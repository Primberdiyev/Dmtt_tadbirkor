import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AttendanceCalendar extends StatefulWidget {
  const AttendanceCalendar({
    super.key,
    required this.controller,
    required this.function,
  });
  final ScrollController controller;
  final Function(DateTime date) function;

  @override
  State<AttendanceCalendar> createState() => _AttendanceCalendarState();
}

class _AttendanceCalendarState extends State<AttendanceCalendar> {
  final double _itemWidth = 80.0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.now();
      if (widget.controller.hasClients) {
        widget.controller.jumpTo((now.day - 1) * _itemWidth);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final theme = context.themes;
    final colors = theme.colors;

    final List<String> weekDays = [
      locale.monday,
      locale.tuesday,
      locale.wednesday,
      locale.thursday,
      locale.friday,
      locale.saturday,
      locale.sunday,
    ];

    final List<String> months = [
      locale.january,
      locale.february,
      locale.march,
      locale.april,
      locale.may,
      locale.june,
      locale.july,
      locale.august,
      locale.september,
      locale.october,
      locale.november,
      locale.december,
    ];

    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    return BlocBuilder<AttendanceBloc, AttendanceState>(
      buildWhen: (previous, current) =>
          previous.selectedDate != current.selectedDate,
      builder: (context, state) {
        return SizedBox(
          height: 120,
          child: ListView.builder(
            controller: widget.controller,
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemExtent: _itemWidth,
            itemCount: daysInMonth,
            itemBuilder: (context, index) {
              final date = DateTime(now.year, now.month, index + 1);
              final isToday = _isSameDay(date, now);
              final isSelected = _isSameDay(
                date,
                state.selectedDate ?? now,
              );
              final isWeekend = date.weekday == DateTime.saturday ||
                  date.weekday == DateTime.sunday;
              final isFuture = date.isAfter(now);

              final backgroundColor = isWeekend
                  ? colors.button.borderRejection.withValues(alpha: 0.9)
                  : isSelected
                      ? colors.button.bgPrimary
                      : colors.textColors.whiteTextColor;

              final textColor = (isSelected || isWeekend)
                  ? colors.textColors.whiteTextColor
                  : colors.textColors.blackText;

              return GestureDetector(
                onTap: (!isWeekend && !isFuture)
                    ? () => widget.function(date)
                    : null,
                child: Opacity(
                  opacity: isFuture ? 0.5 : 1.0,
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                      border: !(isToday && isSelected)
                          ? Border.all(
                              color: isToday
                                  ? colors.textColors.categoryColor
                                  : colors.button.borderSecond,
                            )
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          weekDays[(date.weekday - 1) % 7],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "${date.day}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          months[date.month - 1],
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
