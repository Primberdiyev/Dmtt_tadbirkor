import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WarningText extends StatelessWidget {
  const WarningText({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.locale;
    return Container(
      height: 150,
      margin: EdgeInsets.only(
        top: 30,
        right: 20,
      ),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colors.backgroundColors.attendanceWarning,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              Icons.error,
              color: colors.backgroundColors.attendanceCount,
            ),
          ),
          Expanded(
            child: Text(
              locale.attendanceWarning,
              maxLines: null,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
