import 'package:common_base/common_base.dart';
import 'package:orders/orders.dart';

class DeleteOrderUseCase extends UseCase<void, int> {
  DeleteOrderUseCase({
    required final OrdersRepository repository,
  }) : _repository = repository;

  final OrdersRepository _repository;
  @override
  void makeRequest(int params) => _repository.deleteOrder(params);
}
