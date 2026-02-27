import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

@RoutePage()
class OrderDetailsPageWrapper extends StatelessWidget {
  const OrderDetailsPageWrapper({
    super.key,
    required this.orderId,
  });
  final int orderId;

  @override
  Widget build(BuildContext context) {
    return OrderDetailsPage(
      orderId: orderId,
    );
  }
}
