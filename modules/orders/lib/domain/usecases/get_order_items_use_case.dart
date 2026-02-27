import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:orders/orders.dart';

class GetOrderItemsUseCase
    extends UseCase<List<OrderItemEntity>, PaginationParams> {
  GetOrderItemsUseCase({required OrdersRepository repository})
      : _repository = repository;
  final OrdersRepository _repository;
  @override
  FutureOr<List<OrderItemEntity>> makeRequest(PaginationParams params) =>
      _repository.getOrdersItemList(params);
}
