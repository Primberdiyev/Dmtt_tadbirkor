import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:orders/orders.dart';

@RoutePage()
class OrdersPageWrapper extends StatelessWidget {
  const OrdersPageWrapper({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return OrdersPage(
      router: OrderItemsRouterImpl(),
    );
  }
}
