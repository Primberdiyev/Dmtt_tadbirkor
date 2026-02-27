import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

class OrderDetailsPage extends StatefulWidget {
  const OrderDetailsPage({
    super.key,
    required this.orderId,
  });
  final int orderId;

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  void initState() {
    super.initState();
    if (mounted) {
      context.read<OrdersBloc>().add(
            GetOrderItemsEvent(orderId: widget.orderId),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    return SafeArea(
      child: Scaffold(
        backgroundColor: colors.backgroundColors.scaffoldColor,
        body: BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) {
            if (state.getOrderItemsStatus.isError) {
              return ShowErrorText();
            } else if (state.getOrderItemsStatus.isSuccess) {
              return ListView(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.only(
                  right: 24,
                  left: 24,
                  top: 30,
                ),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => context.router.pop(),
                        icon: Assets.icons.light.outline.arrowLeft.svg(
                          height: 28.h,
                          width: 28.w,
                          colorFilter: ColorFilter.mode(
                            colors.dropDownColors.dropDownIcon,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 16.w,
                      ),
                      Text(
                        "${locale.order} - #${widget.orderId}",
                        style: textStyles.heading.head4,
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 33.5.h),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.r),
                      color: colors.backgroundColors.scaffoldColor,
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
                        SupplierDetail(),
                        Container(
                          margin: EdgeInsets.only(top: 28.h),
                          width: double.infinity,
                          padding: EdgeInsets.only(
                            top: 20,
                            right: 20,
                            left: 20,
                          ),
                          decoration: BoxDecoration(
                            color: colors.backgroundColors.scaffoldColor,
                            borderRadius: BorderRadius.circular(24),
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
                                locale.products,
                                style: textStyles.heading.head5,
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Column(
                                children: state.orderItems.map(
                                  (item) {
                                    return BuildOrderItems(orderItemEntity: item);
                                  },
                                ).toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            return ShowLoader();
          },
        ),
      ),
    );
  }
}
