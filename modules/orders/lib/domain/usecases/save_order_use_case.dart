import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class SaveOrderUseCase extends UseCase<void, ProductEntity> {
  SaveOrderUseCase({required OrdersRepository repository})
      : _repository = repository;

  final OrdersRepository _repository;
  @override
  void makeRequest(ProductEntity orderModel) =>
      _repository.saveOrder(orderModel);
}
