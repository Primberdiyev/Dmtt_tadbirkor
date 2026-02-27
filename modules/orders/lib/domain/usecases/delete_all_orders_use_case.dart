import 'package:common_base/common_base.dart';
import 'package:orders/orders.dart';

class DeleteAllOrdersUseCase extends UseCase<void, EmptyUseCaseParams> {
  DeleteAllOrdersUseCase({required OrdersRepository repository})
      : _repository = repository;

  final OrdersRepository _repository;
  @override
  void makeRequest(EmptyUseCaseParams params) => _repository.clearOrders();
}
