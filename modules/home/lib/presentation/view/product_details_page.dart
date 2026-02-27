import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart'
    show OrdersBloc, SaveOrderEvent, ShowEmptyIcon;

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({
    super.key,
    required this.categoryModel,
  });
  final CategoryEntity categoryModel;

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final ScrollController controller = ScrollController();
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(
          GetTopProductsEvent(
            category: widget.categoryModel.id,
            pageSize: 15,
          ),
        );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.homeLocale;
    final textStyles = theme.textStyles;
    return SafeArea(
      child: Scaffold(
        backgroundColor: colors.backgroundColors.scaffoldColor,
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: colors.dropDownColors.dropDownIcon,
          ),
          backgroundColor: colors.backgroundColors.scaffoldColor,
          surfaceTintColor: colors.backgroundColors.scaffoldColor,
          title: Text(
            widget.categoryModel.name,
            style: textStyles.heading.head4,
          ),
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state.getTopProdcutsStatus.isError) {
              return ShowErrorText();
            } else if (state.getTopProdcutsStatus.isSuccess) {
              if (state.topProducts.values.first.isEmpty) {
                return Center(
                  child: ShowEmptyIcon(
                    text: locale.noProduct,
                  ),
                );
              }
              return ListView.separated(
                controller: controller,
                physics: const BouncingScrollPhysics(),
                itemCount: state.filteredTopProducts.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final product = state.filteredTopProducts[index];
      
                  return FrequentlyProductItem(
                    productModel: product,
                    function: () {
                      final parentContext = context;
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AddToCartDialog(
                                productModel: product,
                                function: (orderModel) {
                                  parentContext.read<OrdersBloc>().add(
                                        SaveOrderEvent(orderModel: orderModel),
                                      );
                                });
                          });
                    },
                  );
                },
                separatorBuilder: (BuildContext context, int index) =>
                    SizedBox(height: 20.h),
              );
            } else {
              return ShowLoader();
            }
          },
        ),
      ),
    );
  }
}
