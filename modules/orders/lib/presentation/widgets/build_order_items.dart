import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

class BuildOrderItems extends StatelessWidget {
  const BuildOrderItems({
    super.key,
    required this.orderItemEntity,
  });
  final OrderItemEntity orderItemEntity;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;
    return Column(
      children: [
        CustomDivider(
          indent: 1,
          endIndent: 1,
          thickness: 1,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Row(
            children: [
              BuildCachedImage(
                height: 80.h,
                width: 80.w,
                imageUrl: orderItemEntity.imageUrl ?? '',
              ),
              SizedBox(
                width: 16.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    orderItemEntity.productName,
                    style: textStyles.heading.head6,
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                  Text(
                    "${orderItemEntity.count.toString()} kg",
                    style: textStyles.heading.head6.copyWith(
                      color: colors.button.bgPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
