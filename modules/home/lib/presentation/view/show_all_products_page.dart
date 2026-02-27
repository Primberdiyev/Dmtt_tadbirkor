import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class ShowAllProductsPage extends StatefulWidget {
  const ShowAllProductsPage({super.key});

  @override
  State<ShowAllProductsPage> createState() => _ShowAllProductsPageState();
}

class _ShowAllProductsPageState extends State<ShowAllProductsPage> {
  final ScrollController scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    _setUpScrollController();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _setUpScrollController() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 300) {
        context.read<HomeBloc>().add(
              GetLimitedItemsEvent(
                initial: false,
                pageSize: 10,
              ),
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.homeLocale;
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: colors.backgroundColors.scaffoldColor,
          surfaceTintColor: colors.backgroundColors.scaffoldColor,
          centerTitle: true,
          iconTheme: IconThemeData(
            color: colors.dropDownColors.dropDownIcon,
          ),
          title: Text(
            locale.productText,
            style: textStyles.heading.head4,
          ),
        ),
        backgroundColor: colors.backgroundColors.scaffoldColor,
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            final parentContext = context;
            if (state.getLimitedItemsStatus.isSuccess) {
              return SizedBox(
                height: double.infinity,
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: state.limitedItems.length,
                  itemBuilder: (context, index) {
                    final item = state.limitedItems[index];
                    return FrequentlyProductItem(
                      productModel: item,
                      function: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AddToCartDialog(
                                  productModel: item,
                                  function: (item) {
                                    return parentContext.read<OrdersBloc>().add(
                                          SaveOrderEvent(orderModel: item),
                                        );
                                  });
                            });
                      },
                    );
                  },
                ),
              );
            } else if (state.getLimitedItemsStatus.isError) {
              return ShowErrorText();
            }
            return ShowLoader();
          },
        ),
      ),
    );
  }
}
