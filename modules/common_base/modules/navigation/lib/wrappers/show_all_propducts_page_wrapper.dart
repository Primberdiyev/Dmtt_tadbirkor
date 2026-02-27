import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

@RoutePage()
class ShowAllPropductsPageWrapper extends StatelessWidget {
  const ShowAllPropductsPageWrapper({
    super.key,
    this.module = const HomeDiModule(),
  });
  final HomeDiModule module;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => module.get<HomeBloc>()
        ..add(
          GetLimitedItemsEvent(
            pageSize: 10,
            initial: true,
          ),
        ),
      child: ShowAllProductsPage(),
    );
  }
}
