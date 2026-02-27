import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class FrequentlyProductItem extends StatefulWidget {
  const FrequentlyProductItem({
    super.key,
    required this.productModel,
    this.function,
  });
  final ProductEntity productModel;
  final VoidCallback? function;

  @override
  State<FrequentlyProductItem> createState() => _FrequentlyProductItemState();
}

class _FrequentlyProductItemState extends State<FrequentlyProductItem> {
  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final productImagePaths = Assets.images.products;
    final textStyles = context.themes.textStyles;
    final boldIconPaths = Assets.icons.bold;
    final body14 = textStyles.body.mMBody14.copyWith(
      color: colors.textColors.productDetailColor,
    );
    final locale = context.homeLocale;

    return InkWell(
      onTap: () {
        widget.function?.call();
      },
      child: Container(
        padding: EdgeInsets.only(
          bottom: 14.h,
          top: 14.h,
          left: 10.h,
        ),
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
            color: colors.backgroundColors.scaffoldColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 60,
                spreadRadius: 0,
                color: colors.button.shadowColor,
                offset: Offset(0, 4),
              ),
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BuildCachedImage(
              imageUrl: widget.productModel.imageUrl,
              height: 120.h,
              width: 120.w,
            ),
            SizedBox(
              width: 16.w,
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.productModel.name,
                  style: textStyles.heading.head5.copyWith(
                    fontSize: 18.sp,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      boldIconPaths.graph.svg(
                        colorFilter: ColorFilter.mode(
                          colors.iconColors.graphColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      Text(
                        widget.productModel.price != null
                            ? "${widget.productModel.price} ${locale.soum} | "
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
                        "${(widget.productModel.price ?? 0)} ${locale.soum} ",
                        style: body14,
                      ),
                    ],
                  ),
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
          ],
        ),
      ),
    );
  }
}
