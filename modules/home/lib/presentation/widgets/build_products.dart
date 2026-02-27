import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class BuildProducts extends StatelessWidget {
  const BuildProducts({
    super.key,
    required this.item,
  });
  final ProductEntity item;
  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final productImagePaths = Assets.images.products;
    final textStyles = context.themes.textStyles;
    final boldIconPaths = Assets.icons.bold;
    final body14 = textStyles.body.mMBody14.copyWith(
      color: colors.textColors.productDetailColor,
    );
    final width192 = 192.w;
    final height192 = 192.h;

    final locale = context.homeLocale;

    return GestureDetector(
      onTap: () {
        final parentContext = context;
        showDialog(
          context: context,
          builder: (context) {
            return AddToCartDialog(
              productModel: item,
              function: (orderModel) {
                parentContext.read<OrdersBloc>().add(
                      SaveOrderEvent(orderModel: orderModel),
                    );
              },
            );
          },
        );
      },
      child: Container(
        padding: EdgeInsets.only(
          right: 18.w,
          bottom: 16.h,
          left: 14.w,
          top: 14.h,
        ),
        margin: EdgeInsets.only(
          left: 16.w,
          top: 20,
          bottom: 20,
        ),
        decoration: BoxDecoration(
          color: colors.backgroundColors.scaffoldColor,
          borderRadius: BorderRadius.circular(28.r),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Container(
                  height: height192,
                  width: width192,
                  decoration: BoxDecoration(
                    color: colors.backgroundColors.productBackgroundColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: BuildCachedImage(
                    imageUrl: item.imageUrl,
                    height: height192,
                    width: width192,
                  ),
                ),
              ],
            ),
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: textStyles.heading.head5.copyWith(
                      fontSize: 20.sp,
                    ),
                  ),
                  Row(
                    children: [
                      boldIconPaths.graph.svg(
                        colorFilter: ColorFilter.mode(
                          colors.iconColors.graphColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      Text(
                        item.price != null
                            ? "${item.price} ${locale.soum} | "
                            : locale.unknown,
                        style: textStyles.body.mSBody12.copyWith(
                          color: colors.textColors.productDetailColor,
                        ),
                      ),
                      boldIconPaths.wallet.svg(
                        height: 20.h,
                        width: 20.w,
                        colorFilter: ColorFilter.mode(
                          colors.iconColors.walletColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      Text(
                        item.rank != null
                            ? "${item.rank ?? 0} ${item.measure} "
                            : locale.unknown,
                        style: body14,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      productImagePaths.delivery.image(
                        height: 20.h,
                        width: 20.w,
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      Text(
                        locale.businessCompany,
                        style: textStyles.body.mSBody12.copyWith(
                          color: colors.textColors.productDetailColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
