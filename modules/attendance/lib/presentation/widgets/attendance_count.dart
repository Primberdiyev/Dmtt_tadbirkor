import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AttendanceCount extends StatelessWidget {
  const AttendanceCount({
    super.key,
    required this.attendanceCount,
    required this.hasShortGroup,
    required this.shortGroupAttendanceCount,
    required this.employeeCount,
    required this.hasEmployeeCount,
  });
  final int attendanceCount;
  final int shortGroupAttendanceCount;
  final bool hasShortGroup;
  final bool hasEmployeeCount;
  final int employeeCount;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;

    return Container(
      height: 70,
      margin: EdgeInsets.only(
        top: 30,
        right: 20,
      ),
      width: context.screenSize.width - 40,
      decoration: BoxDecoration(
        color: colors.backgroundColors.attendanceCount,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: _countItem(
                icon: Assets.icons.light.outline.user3.svg(
                  height: 40,
                  width: 40,
                  colorFilter: ColorFilter.mode(
                    colors.textColors.whiteTextColor,
                    BlendMode.srcIn,
                  ),
                ),
                value: attendanceCount.toString(),
                textStyle: textStyles.heading.head3,
                color: colors.textColors.whiteTextColor,
              ),
            ),
            if (hasShortGroup)
              Align(
                alignment: Alignment.center,
                child: _countItem(
                  alignment: Alignment.center,
                  icon: Assets.icons.light.outline.user2.svg(
                    height: 40,
                    width: 40,
                    colorFilter: ColorFilter.mode(
                      colors.textColors.whiteTextColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  value: shortGroupAttendanceCount.toString(),
                  textStyle: textStyles.heading.head3,
                  color: colors.textColors.whiteTextColor,
                ),
              ),
            if (hasEmployeeCount)
              Align(
                alignment: Alignment.centerRight,
                child: _countItem(
                  alignment: Alignment.centerRight,
                  icon: Assets.icons.light.outline.user2.svg(
                    height: 40,
                    width: 40,
                    colorFilter: ColorFilter.mode(
                      colors.textColors.whiteTextColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  value: employeeCount.toString(),
                  textStyle: textStyles.heading.head3,
                  color: colors.textColors.whiteTextColor,
                ),
              )
          ],
        ),
      ),
    );
  }

  Widget _countItem({
    required Widget icon,
    required String value,
    required TextStyle textStyle,
    required Color color,
    Alignment alignment = Alignment.centerLeft,
  }) {
    return Align(
      alignment: alignment,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 20),
          Text(value, style: textStyle.copyWith(color: color)),
        ],
      ),
    );
  }
}
