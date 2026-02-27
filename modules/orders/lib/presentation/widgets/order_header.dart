import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:orders/orders.dart';

class OrderHeader extends StatelessWidget {
  const OrderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;
    final now = DateTime.now();
    final month = DateFormat.MMMM().format(now);
    final year = DateTime.now().year;
    return Row(
      children: [
        Assets.icons.uiElements.logo.svg(
          height: 28.h,
          width: 28.w,
        ),
        SizedBox(
          width: 16,
        ),
        Text(
          locale.order,
          style: textStyles.heading.head4,
        ),
        Spacer(),
        Container(
          padding: EdgeInsets.symmetric(
            vertical: 6.h,
            horizontal: 10.w,
          ),
          decoration: BoxDecoration(
            color: colors.accountColors.messageStatus,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Row(
            children: [
              Text(
                "$month, ",
                style: textStyles.body.sbXSBody10.copyWith(
                  color: colors.textColors.whiteTextColor,
                ),
              ),
              Text(
                year.toString(),
                style: textStyles.body.sbXSBody10.copyWith(
                  color: colors.textColors.whiteTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
