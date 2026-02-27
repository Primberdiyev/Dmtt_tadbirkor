import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

abstract class OrdersRepository {
  Future<List<OrdersEntity>> getOrdersList(PaginationParams params);

  Future<List<OrderItemEntity>> getOrdersItemList(PaginationParams params);

  void saveOrder(ProductEntity orderModel);

  void deleteOrder(int id);

  Future<String?> sendOrders(SendOrderParams params);

  void clearOrders();

  List<ProductEntity> getAllOrderedProducts();
}
