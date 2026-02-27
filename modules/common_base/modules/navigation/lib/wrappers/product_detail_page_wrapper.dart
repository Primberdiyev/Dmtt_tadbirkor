import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

@RoutePage()
class ProductDetailPageWrapper extends StatelessWidget {
  const ProductDetailPageWrapper({
    super.key,
    required this.categoryModel,
    this.module = const HomeDiModule(),
  });
  final CategoryEntity categoryModel;
  final HomeDiModule module;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => module.get<HomeBloc>(),
      child: ProductDetailsPage(
        categoryModel: categoryModel,
      ),
    );
  }
}
