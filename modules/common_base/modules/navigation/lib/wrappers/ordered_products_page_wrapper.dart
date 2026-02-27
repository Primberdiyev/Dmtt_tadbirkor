import 'package:auto_route/annotations.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

@RoutePage()
class OrderedProductsPageWrapper extends StatelessWidget {
  const OrderedProductsPageWrapper({
    super.key,
    this.module = const HomeDiModule(),
  });
  final HomeDiModule module;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => module.get<HomeBloc>(),
      child: OrderedProductsPage(),
    );
  }
}
