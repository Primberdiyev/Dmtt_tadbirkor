import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class FrequentlyOrdered extends StatefulWidget {
  const FrequentlyOrdered({super.key});

  @override
  State<FrequentlyOrdered> createState() => _FrequentlyOrderedState();
}

class _FrequentlyOrderedState extends State<FrequentlyOrdered> {
  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final primaryColor = colors.button.bgPrimary;
    final secondaryColor = colors.button.bgUnFocused;
    final textStyles = context.themes.textStyles;

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.getTopProdcutsStatus != current.getTopProdcutsStatus,
      builder: (context, state) {
        final categories = state.categories;
        final parentContext = context;
        if (!state.getTopProdcutsStatus.isError) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  height: 38.h,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: categories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final isSelected = item.id == state.selectedCategoryId;
                      final name = item.name.split(' ').length > 1
                          ? ("${item.name.substring(0, item.name.indexOf(' ') + 5)}...")
                          : item.name;
                      return DmttLoginButton(
                        borderRadius: 20.r,
                        onPressed: () {
                          context
                              .read<HomeBloc>()
                              .add(GetTopProductsEvent(category: item.id));
                        },
                        verticalPadding: 0,
                        horizontalPadding: 0,
                        height: 38,
                        width: 160.w,
                        spacing: 0,
                        buttonColor: isSelected ? primaryColor : secondaryColor,
                        borderColor: primaryColor,
                        borderWith: 2,
                        icon: BuildCachedImage(
                          imageUrl: item.imageUrl,
                          height: 22.h,
                          width: 30.w,
                        ),
                        text: Text(
                          name,
                          style: textStyles.body.sbLBody16.copyWith(
                            color: isSelected
                                ? colors.textColors.whiteTextColor
                                : primaryColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              SizedBox(
                height: 520.h,
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: state.filteredTopProducts.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final product = state.filteredTopProducts[index];
                    return FrequentlyProductItem(
                      productModel: product,
                      function: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AddToCartDialog(
                                  productModel: product,
                                  function: (orderModel) {
                                    parentContext.read<OrdersBloc>().add(
                                          SaveOrderEvent(
                                            orderModel: orderModel,
                                          ),
                                        );
                                  });
                            });
                      },
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: 20.h),
                ),
              ),
            ],
          );
        }
        return ShowErrorText();
      },
    );
  }
}
