import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:orders/orders.dart';

class OrderItemWidget extends StatefulWidget {
  const OrderItemWidget({
    super.key,
    required this.ordersEntity,
    required this.router,
    required this.function,
  });
  final OrdersEntity ordersEntity;
  final OrderItemRouter router;
  final VoidCallback function;

  @override
  State<OrderItemWidget> createState() => _OrderItemState();
}

class _OrderItemState extends State<OrderItemWidget> {
  Color getBGColor(OrderStatuses status, AppThemeColors colors) {
    switch (status) {
      case OrderStatuses.accepted:
        return colors.button.bgPrimary;
      case OrderStatuses.inProgress:
        return colors.button.bgPrimary;
      case OrderStatuses.pending:
        return colors.button.bgPrimary;
      default:
        return colors.backgroundColors.scaffoldColor;
    }
  }

  String getButtonText(OrderStatuses status, L10n locale) {
    switch (status) {
      case OrderStatuses.accepted:
        return locale.done;
      case OrderStatuses.inProgress:
        return locale.active;
      case OrderStatuses.pending:
        return locale.active;
      default:
        return locale.refused;
    }
  }

  Color getBorderColor(OrderStatuses status, AppThemeColors colors) {
    switch (status) {
      case OrderStatuses.rejected:
        return colors.button.borderRejection;
      default:
        return colors.button.borderPlatform;
    }
  }

  AssetGenImage getOrderImage(OrderStatuses status) {
    final images = Assets.images;
    switch (status) {
      case OrderStatuses.accepted:
        return images.order;
      case OrderStatuses.inProgress:
        return images.activeOrder;
      default:
        return images.rejectedOrder;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.locale;
    final textStyles = context.themes.textStyles;
    final time = DateFormat('dd.MM.yyyy')
        .format(widget.ordersEntity.daedLine ?? DateTime.now());
    final orderStatus = widget.ordersEntity.orderStatuses;
    final whiteColor = colors.textColors.whiteTextColor;

    return Container(
      padding: EdgeInsets.all(14),
      margin: EdgeInsets.only(
        left: 15.w,
        right: 15.w,
        top: 20.h,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.backgroundColors.orderItemColor,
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              getOrderImage(orderStatus).image(
                height: 120.h,
                width: 120.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        locale.order,
                        style: textStyles.heading.head5,
                      ),
                      Text(
                        '- #${widget.ordersEntity.id}',
                        style: textStyles.heading.head5,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                      "${widget.ordersEntity.itemsCount} ${locale.productCount} $time",
                      style: textStyles.body.mSBody12,
                    ),
                  ),
                  DmttTextButton(
                    borderWith: 1,
                    height: 24,
                    width: 83,
                    horizontalPadding: 0,
                    verticalPadding: 0,
                    onPressed: () {},
                    foregroundColor: whiteColor,
                    text: Text(
                      getButtonText(orderStatus, locale),
                      style: textStyles.body.sbXSBody10.copyWith(
                        color: orderStatus.isRejected
                            ? colors.textColors.rejectedColor
                            : whiteColor,
                      ),
                    ),
                    buttonColor: getBGColor(orderStatus, colors),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16.h),
          if (!orderStatus.isRejected)
            Column(
              children: [
                const CustomDivider(
                  indent: 1,
                  endIndent: 1,
                  thickness: 1,
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DmttTextButton(
                      borderWith: 2,
                      horizontalPadding: 0,
                      verticalPadding: 0,
                      height: 32,
                      width: 140.w,
                      onPressed: () {},
                      foregroundColor: whiteColor,
                      borderColor:
                          getBorderColor(OrderStatuses.rejected, colors),
                      text: Text(
                        locale.complain,
                        style: textStyles.body.sbMBody14.copyWith(
                          color: colors.textColors.rejectedColor,
                        ),
                      ),
                      buttonColor: getBGColor(OrderStatuses.rejected, colors),
                    ),
                    SizedBox(width: 12.w),
                    DmttTextButton(
                      horizontalPadding: 0,
                      verticalPadding: 0,
                      height: 32,
                      width: 140.w,
                      onPressed: widget.function,
                      foregroundColor: whiteColor,
                      text: Text(
                        locale.details,
                        style: textStyles.body.sbMBody14.copyWith(
                          color: colors.textColors.whiteTextColor,
                        ),
                      ),
                      buttonColor: getBGColor(orderStatus, colors),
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
