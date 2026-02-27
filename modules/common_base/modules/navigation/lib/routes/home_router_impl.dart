import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class HomeRouterImpl implements HomeRouter {
  @override
  void pop(BuildContext context) => context.router.pop();

  @override
  void navigateToAllProducts(BuildContext context) =>
      context.router.push(ShowAllPropductsPageRoute());

  @override
  void navigateToProductDetail(
          BuildContext context, CategoryEntity categoryModel) =>
      context.router.push(ProductDetailPageRoute(categoryModel: categoryModel));

  @override
  Future<void> navigateToOrderedProducts(BuildContext context) =>
      context.router.push(
        OrderedProductsPageRoute(),
      );
}
