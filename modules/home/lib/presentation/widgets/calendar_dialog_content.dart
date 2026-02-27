import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CalendarDialogContent extends StatefulWidget {
  const CalendarDialogContent({
    super.key,
    required this.sendOrderFunction,
    required this.order,
  });

  final Function(List<ProductEntity> order, DateTime date) sendOrderFunction;
  final List<ProductEntity> order;

  @override
  State<CalendarDialogContent> createState() => _CalendarDialogContentState();
}

class _CalendarDialogContentState extends State<CalendarDialogContent> {
  final TextEditingController controller = TextEditingController();
  final ValueNotifier<List<DateTime>> selectedDates =
      ValueNotifier([DateTime.now()]);
  ValueNotifier<bool> isCalendarNotifier = ValueNotifier(true);

  final MaskTextInputFormatter dateMaskFormatter = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    final formattedToday = DateFormat('dd/MM/yyyy').format(today);
    controller.text = formattedToday;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String formattedDate(DateTime? time) {
    final now = DateTime.now();
    const String pattern = 'EEE, d-MMM';

    try {
      return DateFormat(pattern, 'uz').format(time ?? now);
    } catch (e) {
      return DateFormat(pattern, 'en_US').format(time ?? now);
    }
  }

  DateTime? _validateAndGetDate(
      BuildContext context, String input, L10n locale) {
    final colors = context.themes.colors;
    if (input.isEmpty) {
      AppSnackBarService.showText(
        context,
        locale.enterDate,
        color: colors.textColors.rejectedColor,
      );
      return null;
    }

    final regex =
        RegExp(r'^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/[0-9]{4}$');
    if (!regex.hasMatch(input)) {
      AppSnackBarService.showText(
        context,
        locale.invalidDateFormat,
        color: colors.textColors.rejectedColor,
      );
      return null;
    }

    try {
      final parts = input.split('/');
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      final selectedDate = DateTime(year, month, day);

      final today = DateTime.now();
      if (selectedDate.isBefore(DateTime(today.year, today.month, today.day))) {
        AppSnackBarService.showText(
          context,
          locale.dateCannotBePast,
          color: colors.textColors.rejectedColor,
        );
        return null;
      }

      return selectedDate;
    } catch (e) {
      AppSnackBarService.showText(
        context,
        locale.invalidDate,
        color: colors.textColors.rejectedColor,
      );
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.homeLocale;

    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: colors.backgroundColors.scaffoldColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      content: ValueListenableBuilder(
        valueListenable: selectedDates,
        builder: (context, dates, child) {
          return ValueListenableBuilder(
            valueListenable: isCalendarNotifier,
            builder: (context, isCalendar, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colors.button.bgPrimary,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25.0),
                        topRight: Radius.circular(25.0),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.selectDate,
                          style: textStyles.body.bSBody12.copyWith(
                            color: colors.textColors.whiteTextColor
                                .withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formattedDate(dates.first),
                              style: textStyles.heading.head4.copyWith(
                                color: colors.textColors.whiteTextColor,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => isCalendarNotifier.value =
                                  !isCalendarNotifier.value,
                              child: isCalendar
                                  ? Assets.icons.bold.edit.svg(
                                      height: 20,
                                      width: 20,
                                      colorFilter: ColorFilter.mode(
                                        colors.textColors.whiteTextColor,
                                        BlendMode.srcIn,
                                      ),
                                    )
                                  : Assets.icons.bold.calendar.svg(
                                      height: 20,
                                      width: 20,
                                      colorFilter: ColorFilter.mode(
                                        colors.textColors.whiteTextColor,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(top: 15, right: 10, left: 10),
                    child: isCalendar
                        ? SizedBox(
                            width: 320,
                            height: 300,
                            child: CalendarDatePicker2(
                              config: CalendarDatePicker2Config(
                                firstDate: DateTime.now(),
                                controlsTextStyle:
                                    textStyles.body.mLBody16.copyWith(
                                  color: colors.dropDownColors.dropDownIcon,
                                ),
                                selectedMonthTextStyle:
                                    textStyles.body.mMBody14.copyWith(
                                  color: colors.textColors.whiteTextColor,
                                ),
                                disableMonthPicker: true,
                                disabledDayTextStyle:
                                    textStyles.body.rMBody14.copyWith(
                                  color: colors.dropDownColors.dropDownIcon
                                      .withValues(alpha: 0.6),
                                ),
                                daySplashColor: colors.textColors.transparent,
                                calendarType: CalendarDatePicker2Type.single,
                                selectedDayHighlightColor:
                                    colors.button.bgPrimary,
                                dayTextStyle: TextStyle(
                                  color: colors.dropDownColors.dropDownIcon,
                                ),
                                selectedDayTextStyle:
                                    textStyles.body.bMBody14.copyWith(
                                  color: colors.textColors.whiteTextColor,
                                ),
                                weekdayLabelTextStyle:
                                    textStyles.body.bMBody14.copyWith(
                                  color: colors.dropDownColors.dropDownIcon
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                              displayedMonthDate: DateTime.now(),
                              value: selectedDates.value.isNotEmpty
                                  ? selectedDates.value
                                  : [DateTime.now()],
                              onValueChanged: (dates) {
                                selectedDates.value = dates;
                              },
                            ),
                          )
                        : CustomInputField(
                            controller: controller,
                            hintText: locale.dateFormat,
                            borderColor: colors.button.bgPrimary,
                            inputFormatters: [dateMaskFormatter],
                            textInputType: TextInputType.number,
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        right: 12.0, bottom: 8.0, top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            locale.cancel,
                            style: textStyles.body.bSBody12.copyWith(
                              color: colors.button.bgPrimary,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            DateTime? selectedDate;

                            if (isCalendarNotifier.value) {
                              selectedDate = selectedDates.value.first;
                            } else {
                              selectedDate = _validateAndGetDate(
                                context,
                                controller.text.trim(),
                                locale,
                              );
                              if (selectedDate == null) return;
                            }

                            widget.sendOrderFunction(
                                widget.order, selectedDate);
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            locale.ok,
                            style: textStyles.body.bSBody12.copyWith(
                              color: colors.button.bgPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
