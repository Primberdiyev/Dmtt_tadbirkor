part of 'orders_bloc.dart';

@freezed
abstract class OrdersState with _$OrdersState {
  const factory OrdersState({
    @Default(Statuses.initial) Statuses getOrderStatus,
    @Default(Statuses.initial) Statuses getOrderItemsStatus,
    @Default(Statuses.initial) Statuses sendOrderStatus,
    @Default(Statuses.initial) Statuses getOrderedProductsStatus,
    @Default([]) List<OrdersEntity> inProgressOrders,
    @Default([]) List<OrdersEntity> acceptedOrders,
    @Default([]) List<OrdersEntity> rejectedOrders,
    @Default([]) List<OrdersEntity> allOrders,
    @Default([]) List<ProductEntity> orderedProducts,
    Failure? error,
    @Default([]) List<OrderItemEntity> orderItems,
  }) = _OrdersState;

  const OrdersState._();
}
