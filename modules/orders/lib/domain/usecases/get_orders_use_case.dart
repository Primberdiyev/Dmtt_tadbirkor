import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:orders/orders.dart';

class GetOrdersUseCase extends UseCase<List<OrdersEntity>, PaginationParams> {
  GetOrdersUseCase({required OrdersRepository orderRepository})
      : _ordersRepository = orderRepository;
  final OrdersRepository _ordersRepository;

  @override
  FutureOr<List<OrdersEntity>> makeRequest(PaginationParams params) =>
      _ordersRepository.getOrdersList(params);
}
