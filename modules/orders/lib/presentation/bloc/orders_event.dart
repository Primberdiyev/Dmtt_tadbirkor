part of 'orders_bloc.dart';

@immutable
abstract class OrdersEvent {
  const OrdersEvent();
}

class GetOrdersEvent extends OrdersEvent {
  const GetOrdersEvent({this.orderStatus = OrderStatuses.inProgress});

  final OrderStatuses orderStatus;
}

class GetOrderItemsEvent extends OrdersEvent {
  const GetOrderItemsEvent({required this.orderId});
  final int orderId;
}

class DeleteAllOrdersEvent extends OrdersEvent {}

class SendOrdersEvent extends OrdersEvent {
  const SendOrdersEvent({
    required this.products,
    required this.dateTime,
  });

  final List<ProductEntity> products;
  final DateTime dateTime;
}

class DeleteOrderEvent extends OrdersEvent {
  const DeleteOrderEvent({required this.id});

  final int id;
}

class GetOrderedProductsEvent extends OrdersEvent {}

class SaveOrderEvent extends OrdersEvent {
  const SaveOrderEvent({required this.orderModel});

  final ProductEntity orderModel;
}
