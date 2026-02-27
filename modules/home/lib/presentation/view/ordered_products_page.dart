import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class OrderedProductsPage extends StatefulWidget {
  const OrderedProductsPage({super.key});

  @override
  State<OrderedProductsPage> createState() => _OrderedProductsPageState();
}

class _OrderedProductsPageState extends State<OrderedProductsPage> {
  @override
  void initState() {
    if (context.mounted) {
      context.read<OrdersBloc>().add(
            GetOrderedProductsEvent(),
          );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.homeLocale;
    return BlocConsumer<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          (previous.sendOrderStatus != current.sendOrderStatus),
      listener: (context, state) {
        final parentContext = context;
        if (state.sendOrderStatus.isError) {
          return AppSnackBarService.showText(context, state.error?.message);
        }
        if (state.sendOrderStatus.isSuccess) {
          showDialog(
              context: context,
              builder: (context) {
                return CongratsDialog(
                  function: () => parentContext.read<OrdersBloc>().add(
                        DeleteAllOrdersEvent(),
                      ),
                );
              });
        }
      },
      builder: (context, state) {
        return SafeArea(
          child: Scaffold(
            backgroundColor: colors.backgroundColors.scaffoldColor,
            appBar: AppBar(
              title: Text(
                locale.cart,
                style: textStyles.heading.head4,
              ),
              iconTheme: IconThemeData(
                color: colors.dropDownColors.dropDownIcon,
              ),
              backgroundColor: colors.backgroundColors.scaffoldColor,
              surfaceTintColor: colors.backgroundColors.scaffoldColor,
            ),
            body: Column(
              children: [
                Expanded(
                  child: (state.orderedProducts.isEmpty)
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: ShowEmptyIcon(
                            text: locale.noProduct,
                          ),
                        )
                      : Container(
                          margin: EdgeInsets.only(
                            left: 24,
                            right: 24,
                            top: 35,
                            bottom: 135,
                          ),
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: colors.backgroundColors.scaffoldColor,
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0, 4),
                                  blurRadius: 60,
                                  spreadRadius: 0,
                                  color: colors.button.shadowColor,
                                ),
                              ]),
                          child: ListView.separated(
                            itemCount: state.orderedProducts.length,
                            itemBuilder: (context, index) {
                              final orders = state.orderedProducts;
                              return OrderedProductItem(
                                orderModel: orders[index],
                              );
                            },
                            separatorBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: CustomDivider(
                                indent: 1,
                                endIndent: 1,
                                thickness: 1,
                              ),
                            ),
                          ),
                        ),
                ),
              ],
            ),
            bottomNavigationBar: SafeArea(
              child: state.orderedProducts.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(
                        bottom: 60,
                        left: 24,
                        right: 24,
                      ),
                      child: OrderButton(
                        isLoading: state.sendOrderStatus.isLoading,
                        orders: state.orderedProducts,
                      ),
                    )
                  : SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}
