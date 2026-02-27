import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class SendOrderUseCase extends UseCase<String?, SendOrderParams> {
  SendOrderUseCase({required OrdersRepository repository})
      : _repository = repository;

  final OrdersRepository _repository;
  @override
  FutureOr<String?> makeRequest(SendOrderParams params) =>
      _repository.sendOrders(params);
}
