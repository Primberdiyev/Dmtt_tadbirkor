import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

class SupplierDetail extends StatelessWidget {
  const SupplierDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.backgroundColors.scaffoldColor,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 60,
            spreadRadius: 0,
            color: colors.button.shadowColor,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            locale.supplier,
            style: textStyles.heading.head5,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: CustomDivider(
              indent: 2,
              endIndent: 1,
              thickness: 1,
            ),
          ),
          Row(
            children: [
              Assets.images.defaultUser.image(
                height: 52.h,
                width: 52.w,
              ),
              SizedBox(
                width: 16.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.companyName,
                    style: textStyles.body.sbLBody16,
                  ),
                  SizedBox(
                    height: 6.h,
                  ),
                  Text(
                    locale.deliver,
                    style: textStyles.body.mSBody12,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
