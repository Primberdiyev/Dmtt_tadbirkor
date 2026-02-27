import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class EnterAttendance extends StatefulWidget {
  const EnterAttendance({
    super.key,
    required this.isActive,
    required this.isLoading,
    required this.hasShortGroup,
    required this.hasEmployee,
  });

  final bool isActive;
  final bool isLoading;
  final bool hasShortGroup;
  final bool hasEmployee;

  @override
  State<EnterAttendance> createState() => _EnterAttendanceState();
}

class _EnterAttendanceState extends State<EnterAttendance> {
  final TextEditingController controller = TextEditingController();
  final TextEditingController shortGroupController = TextEditingController();
  final TextEditingController emplyeeController = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    shortGroupController.dispose();
    emplyeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.locale;
    final isActive = widget.isActive;

    return Container(
      margin: const EdgeInsets.only(
        top: 30,
        right: 20,
        bottom: 100,
      ),
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: isActive
            ? colors.backgroundColors.enterAttendanceActive
            : colors.backgroundColors.enterAttendanceNotActive,
      ),
      child: Column(
        children: [
          Text(
            locale.enterAttendance,
            style: textStyles.body.sbLBody16,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: SizedBox(
              height: 40,
              child: CustomInputField(
                controller: controller,
                isEnabled: isActive,
                iconPath: Assets.icons.bold.user3,
                hintText: locale.childrenCount,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          widget.hasShortGroup
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: SizedBox(
                    height: 40,
                    child: CustomInputField(
                      controller: shortGroupController,
                      isEnabled: isActive,
                      iconPath: Assets.icons.bold.user2,
                      hintText: locale.shortGroupCount,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                )
              : SizedBox.shrink(),
          widget.hasEmployee
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: SizedBox(
                    height: 40,
                    child: CustomInputField(
                      controller: emplyeeController,
                      isEnabled: isActive,
                      iconPath: Assets.icons.bold.user2,
                      hintText: locale.enterEmployeeCount,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                )
              : SizedBox.shrink(),
          DmttTextButton(
            isLoading: widget.isLoading,
            elevation: 0,
            height: 40,
            verticalPadding: 0,
            borderRadius: 25,
            horizontalPadding: 0,
            onPressed: isActive
                ? () {
                    final count = int.tryParse(controller.text) ?? 0;
                    final shortGroupCount =
                        int.tryParse(shortGroupController.text) ?? 0;
                    final employeeCount =
                        int.tryParse(emplyeeController.text) ?? 0;

                    if (count == 0 ||
                        (widget.hasShortGroup == true &&
                            shortGroupCount == 0) ||
                        (widget.hasEmployee == true && employeeCount == 0)) {
                      AppSnackBarService.showText(
                        context,
                        locale.enterChildrenCount,
                      );
                      return;
                    }
                    context.read<AttendanceBloc>().add(
                          EnterAttendanceEvent(
                            morningChildCount: count,
                            shortGroupChildCount: shortGroupCount,
                            employeeCount: employeeCount,
                          ),
                        );
                    controller.clear();
                    shortGroupController.clear();
                    emplyeeController.clear();
                  }
                : null,
            foregroundColor: colors.textColors.whiteTextColor,
            text: Text(
              isActive ? locale.send : locale.notAttendanceTime,
              style: textStyles.body.mLBody16.copyWith(
                color: colors.textColors.whiteTextColor,
              ),
            ),
            buttonColor:
                isActive ? colors.button.bgPrimary : colors.button.iconInactive,
          ),
        ],
      ),
    );
  }
}
