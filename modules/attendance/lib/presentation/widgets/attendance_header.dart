import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AttendanceHeader extends StatelessWidget {
  const AttendanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final theme = context.themes;
    final textStyles = theme.textStyles;
    return Row(
      children: [
        Assets.icons.uiElements.logo.svg(
          height: 35.h,
          width: 35.w,
        ),
        SizedBox(
          width: 15,
        ),
        Text(
          locale.attendance,
          style: textStyles.heading.head4,
        ),
      ],
    );
  }
}
