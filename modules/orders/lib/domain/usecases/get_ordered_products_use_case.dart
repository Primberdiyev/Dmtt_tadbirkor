import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class GetOrderedProductsUseCase
    extends UseCase<List<ProductEntity>, EmptyUseCaseParams> {
  GetOrderedProductsUseCase({required OrdersRepository repository})
      : _repository = repository;

  final OrdersRepository _repository;
  @override
  List<ProductEntity> makeRequest(EmptyUseCaseParams params) =>
      _repository.getAllOrderedProducts();
}
