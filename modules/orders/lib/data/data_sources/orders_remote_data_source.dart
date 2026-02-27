import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:orders/orders.dart';

abstract class OrdersRemoteDataSource {
  Future<OrdersResponseDto> getOrdersList(PaginationParams params);

  Future<OrderItemsResponseDto> getOrdersItemList(PaginationParams params);

  Future<SendOrderResponseDto> sendOrders(SendOrderParams params);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  OrdersRemoteDataSourceImpl({required ApiService apiService})
      : _apiService = apiService;
  final ApiService _apiService;
  @override
  Future<OrdersResponseDto> getOrdersList(PaginationParams params) {
    return _apiService.get(
      Endpoints.orders,
      parser: ObjectParser(OrdersResponseDto.fromJson),
      params: params.toJson(),
    );
  }

  @override
  Future<OrderItemsResponseDto> getOrdersItemList(PaginationParams params) {
    return _apiService.get(
      Endpoints.orderItems,
      parser: ObjectParser(
        OrderItemsResponseDto.fromJson,
      ),
      params: params.toJson(),
    );
  }

  @override
  Future<SendOrderResponseDto> sendOrders(SendOrderParams params) {
    return _apiService.post(
      Endpoints.orders,
      body: params.toJson(),
      parser: ObjectParser(
        SendOrderResponseDto.fromJson,
      ),
    );
  }
}
