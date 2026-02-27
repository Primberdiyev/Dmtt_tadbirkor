import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:orders/orders.dart';

part 'orders_event.dart';
part 'orders_state.dart';
part 'orders_bloc.freezed.dart';

class OrdersBloc extends BaseBloc<OrdersEvent, OrdersState> {
  OrdersBloc({
    required GetOrdersUseCase getOrdersUseCase,
    required GetOrderItemsUseCase getOrderItemsUseCase,
    required SaveOrderUseCase saveOrderUseCase,
    required GetOrderedProductsUseCase getOrderedProductsUseCase,
    required DeleteOrderUseCase deleteOrderUseCase,
    required SendOrderUseCase sendOrderUseCase,
    required DeleteAllOrdersUseCase deleteAllOrdersUseCase,
  })  : _getOrdersUseCase = getOrdersUseCase,
        _getOrderItemsUseCase = getOrderItemsUseCase,
        _saveOrderUseCase = saveOrderUseCase,
        _getOrderedProductsUseCase = getOrderedProductsUseCase,
        _deleteOrderUseCase = deleteOrderUseCase,
        _sendOrderUseCase = sendOrderUseCase,
        _deleteAllOrdersUseCase = deleteAllOrdersUseCase,
        super(OrdersState()) {
    on<GetOrdersEvent>(_getOrders);
    on<GetOrderItemsEvent>(getOrderItems);
    on<SaveOrderEvent>(saveOrder);
    on<GetOrderedProductsEvent>(getOrderedProducts);
    on<DeleteOrderEvent>(deleteOrder);
    on<SendOrdersEvent>(sendOrder);
    on<DeleteAllOrdersEvent>(deleteAllOrders);
  }
  final GetOrdersUseCase _getOrdersUseCase;
  final GetOrderItemsUseCase _getOrderItemsUseCase;
  final SaveOrderUseCase _saveOrderUseCase;
  final GetOrderedProductsUseCase _getOrderedProductsUseCase;
  final DeleteOrderUseCase _deleteOrderUseCase;
  final SendOrderUseCase _sendOrderUseCase;
  final DeleteAllOrdersUseCase _deleteAllOrdersUseCase;
  Future<void> _getOrders(
    GetOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    if (state.allOrders.isNotEmpty) {
      return;
    }
    emit(state.copyWith(getOrderStatus: Statuses.loading));

    final PaginationParams params = PaginationParams(
      pageSize: 100,
      page: 1,
    );

    final result = await _getOrdersUseCase(params);

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          getOrderStatus: Statuses.error,
        ),
      ),
      onSuccess: (orders) {
        final inProgressOrders = orders
            .where((order) =>
                (order.orderStatuses == OrderStatuses.inProgress) ||
                (order.orderStatuses == OrderStatuses.pending))
            .toList();
        final acceptedOrders = orders
            .where((order) => (order.orderStatuses == OrderStatuses.accepted))
            .toList();
        final rejectedOrders = orders
            .where((order) => (order.orderStatuses == OrderStatuses.rejected))
            .toList();
        emit(
          state.copyWith(
            getOrderStatus: Statuses.success,
            allOrders: orders,
            inProgressOrders: inProgressOrders,
            acceptedOrders: acceptedOrders,
            rejectedOrders: rejectedOrders,
          ),
        );
      },
    );
  }

  Future<void> getOrderItems(
    GetOrderItemsEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(state.copyWith(
      getOrderItemsStatus: Statuses.loading,
    ));

    final PaginationParams params = PaginationParams(
      page: 1,
      pageSize: 50,
      orderId: event.orderId,
    );
    final result = await _getOrderItemsUseCase(params);
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          getOrderItemsStatus: Statuses.error,
        ),
      ),
      onSuccess: (orderItems) {
        emit(
          state.copyWith(
            orderItems: orderItems,
            getOrderItemsStatus: Statuses.success,
          ),
        );
      },
    );
  }

  void saveOrder(SaveOrderEvent event, Emitter<OrdersState> emit) async {
    emit(state.copyWith(getOrderedProductsStatus: Statuses.loading));
    final result = await _saveOrderUseCase(event.orderModel);
    result.fold(
        onFailure: (e) => emit(
              state.copyWith(
                error: e,
                getOrderedProductsStatus: Statuses.error,
              ),
            ),
        onSuccess: (_) {
          add(GetOrderedProductsEvent());
        });
  }

  void getOrderedProducts(
      GetOrderedProductsEvent event, Emitter<OrdersState> emit) async {
    emit(
      state.copyWith(
        getOrderedProductsStatus: Statuses.loading,
      ),
    );
    final result = await _getOrderedProductsUseCase(EmptyUseCaseParams());

    result.fold(
      onFailure: (e) => emit(
        state.copyWith(
          error: e,
          getOrderedProductsStatus: Statuses.success,
        ),
      ),
      onSuccess: (products) => emit(
        state.copyWith(
          orderedProducts: products,
          getOrderedProductsStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> deleteOrder(
      DeleteOrderEvent event, Emitter<OrdersState> emit) async {
    emit(
      state.copyWith(
        getOrderedProductsStatus: Statuses.loading,
      ),
    );
    final result = await _deleteOrderUseCase(event.id);
    result.fold(
      onFailure: (e) => emit(state.copyWith(
        error: e,
        getOrderedProductsStatus: Statuses.error,
      )),
      onSuccess: (_) => emit(
        state.copyWith(
          getOrderedProductsStatus: Statuses.success,
        ),
      ),
    );

    add(GetOrderedProductsEvent());
  }

  Future<void> sendOrder(
      SendOrdersEvent event, Emitter<OrdersState> emit) async {
    final orders = event.products
        .map(
          (product) => product.topOrderModel(),
        )
        .toList();
    final params = SendOrderParams(
      deadline: event.dateTime.toUtc().toIso8601String(),
      items: orders,
    );
    final result = await _sendOrderUseCase(params);
    result.fold(
        onFailure: (e) => emit(
              state.copyWith(
                error: e,
                sendOrderStatus: Statuses.error,
              ),
            ),
        onSuccess: (_) {
          emit(
            state.copyWith(
              sendOrderStatus: Statuses.success,
            ),
          );
          add(GetOrdersEvent());
        });
  }

  void deleteAllOrders(
      DeleteAllOrdersEvent event, Emitter<OrdersState> emit) async {
    await _deleteAllOrdersUseCase(
      EmptyUseCaseParams(),
    );
    add(GetOrderedProductsEvent());
  }
}
