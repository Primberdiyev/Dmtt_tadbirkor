import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:orders/orders.dart';

class OrderItemsRouterImpl implements OrderItemRouter {
  @override
  void navigateToOrderItems(BuildContext context, int orderId) =>
      context.router.push(
        OrderDetailsPageRoute(orderId: orderId),
      );
}
