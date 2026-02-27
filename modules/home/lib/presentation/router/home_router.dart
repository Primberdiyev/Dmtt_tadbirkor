import 'package:flutter/material.dart';
import 'package:home/home.dart';

abstract class HomeRouter {
  void pop(BuildContext context);

  void navigateToAllProducts(BuildContext context);

  void navigateToProductDetail(
      BuildContext context, CategoryEntity categoryModel);

  Future<void> navigateToOrderedProducts(BuildContext context);
}
