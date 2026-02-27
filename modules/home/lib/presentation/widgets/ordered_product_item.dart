import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class OrderedProductItem extends StatelessWidget {
  const OrderedProductItem({
    super.key,
    required this.orderModel,
  });
  final ProductEntity orderModel;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      children: [
        Container(
          height: 80.h,
          width: 80.w,
          margin: EdgeInsets.only(right: 16.w),
          decoration: BoxDecoration(
            color: colors.backgroundColors.productBackgroundColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: BuildCachedImage(
            imageUrl: orderModel.imageUrl,
            height: 80.h,
            width: 80.w,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              orderModel.name,
              style: textStyles.heading.head6,
            ),
            SizedBox(
              height: 12.h,
            ),
            Text(
              "${orderModel.count} ${orderModel.measure}",
              style: textStyles.heading.head6.copyWith(
                color: colors.button.bgPrimary,
              ),
            ),
          ],
        ),
        Spacer(),
        Column(
          children: [
            Assets.icons.bold.edit.svg(
              height: 20.h,
              width: 20.w,
              colorFilter:
                  ColorFilter.mode(colors.button.bgPrimary, BlendMode.srcIn),
            ),
            SizedBox(
              height: 20.h,
            ),
            InkWell(
              onTap: () => context.read<OrdersBloc>().add(
                    DeleteOrderEvent(id: orderModel.id),
                  ),
              child: Assets.icons.bold.delete.svg(
                height: 20.h,
                width: 20.w,
                colorFilter: ColorFilter.mode(
                  colors.button.borderRejection,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
