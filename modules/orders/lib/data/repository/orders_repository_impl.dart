import 'package:common_base/common_base.dart';
import 'package:home/domain/entity/product_entity.dart';
import 'package:home/domain/entity/send_order_params.dart';
import 'package:orders/orders.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  const OrdersRepositoryImpl({
    required OrdersRemoteDataSource remoteDataSource,
    required OrderLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final OrdersRemoteDataSource _remoteDataSource;
  final OrderLocalDataSource _localDataSource;

  @override
  Future<List<OrdersEntity>> getOrdersList(PaginationParams params) async {
    List<OrdersEntity> result = [];
    final OrdersResponseDto orders =
        await _remoteDataSource.getOrdersList(params);
    orders.results?.forEach((order) {
      result.add(order.toEntity());
    });
    return result;
  }

  @override
  Future<List<OrderItemEntity>> getOrdersItemList(
    PaginationParams params,
  ) async {
    List<OrderItemEntity> result = [];
    final OrderItemsResponseDto orders =
        await _remoteDataSource.getOrdersItemList(params);

    orders.results?.forEach((orderItem) {
      result.add(orderItem.toEntity());
    });

    return result;
  }

  @override
  void clearOrders() => _localDataSource.removeOrders();

  @override
  void deleteOrder(int id) {
    _localDataSource.removeOrder(id);
  }

  @override
  void saveOrder(ProductEntity orderModel) {
    _localDataSource.saveOrder(orderModel);
  }

  @override
  Future<String?> sendOrders(SendOrderParams params) async {
    final result = await _remoteDataSource.sendOrders(params);
    return result.deadline;
  }

  @override
  List<ProductEntity> getAllOrderedProducts() {
    return _localDataSource.getOrders();
  }
}
