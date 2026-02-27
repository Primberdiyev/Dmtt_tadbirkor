import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';
import 'package:profile/profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.router});
  final HomeRouter router;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    if (mounted) {
      context.read<ProfileBloc>().add(GetUserDataEvent());
      final bloc = context.read<HomeBloc>();
      bloc.add(GetCategoriesEvent());
      bloc.add(GetLimitedItemsEvent());
      context.read<OrdersBloc>().add(
            GetOrderedProductsEvent(),
          );
      _setUpScrollController();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  void _setUpScrollController() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        context.read<HomeBloc>().add(
              GetLimitedItemsEvent(initial: false),
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.homeLocale;
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    final head5 = textStyles.heading.head5;
    final body16 = textStyles.body.bLBody16.copyWith(
      color: colors.button.bgPrimary,
    );

    return ListView(
      padding: EdgeInsets.zero,
      physics: BouncingScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 26.h,
            right: 15.w,
            left: 20.w,
          ),
          child: Column(
            children: [
              UserDataAndCart(
                function: () =>
                    widget.router.navigateToOrderedProducts(context).then((v) {
                  if (context.mounted) {
                    context.read<OrdersBloc>().add(GetOrderedProductsEvent());
                  }
                }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24).h,
                child: CustomInputField(
                  controller: controller,
                  hintText: locale.whatYouNeed,
                  iconPath: Assets.icons.light.outline.search,
                  hintTextStyle: textStyles.body.rMBody14.copyWith(
                    color: colors.textColors.hintTextColor,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    locale.news,
                    style: head5,
                  ),
                  Text(
                    locale.all,
                    style: body16,
                  ),
                ],
              ),
              SizedBox(
                height: 24.h,
              ),
              SpecialOffer(),
              Products(
                router: widget.router,
              ),
              SizedBox(
                height: 24.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    locale.products,
                    style: head5,
                  ),
                  TextButton(
                    onPressed: () =>
                        widget.router.navigateToAllProducts(context),
                    child: Text(
                      locale.all,
                      style: body16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        LimitedProducts(scrollController: scrollController),
        Padding(
          padding: EdgeInsets.only(
            top: 24,
            right: 24,
            left: 24,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    locale.frequentOrders,
                    style: head5,
                  ),
                  Text(
                    locale.all,
                    style: body16,
                  ),
                ],
              ),
              SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
        FrequentlyOrdered(),
      ],
    );
  }
}
