// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrdersState {
  Statuses get getOrderStatus;
  Statuses get getOrderItemsStatus;
  Statuses get sendOrderStatus;
  Statuses get getOrderedProductsStatus;
  List<OrdersEntity> get inProgressOrders;
  List<OrdersEntity> get acceptedOrders;
  List<OrdersEntity> get rejectedOrders;
  List<OrdersEntity> get allOrders;
  List<ProductEntity> get orderedProducts;
  Failure? get error;
  List<OrderItemEntity> get orderItems;

  /// Create a copy of OrdersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrdersStateCopyWith<OrdersState> get copyWith =>
      _$OrdersStateCopyWithImpl<OrdersState>(this as OrdersState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrdersState &&
            (identical(other.getOrderStatus, getOrderStatus) ||
                other.getOrderStatus == getOrderStatus) &&
            (identical(other.getOrderItemsStatus, getOrderItemsStatus) ||
                other.getOrderItemsStatus == getOrderItemsStatus) &&
            (identical(other.sendOrderStatus, sendOrderStatus) ||
                other.sendOrderStatus == sendOrderStatus) &&
            (identical(
                    other.getOrderedProductsStatus, getOrderedProductsStatus) ||
                other.getOrderedProductsStatus == getOrderedProductsStatus) &&
            const DeepCollectionEquality()
                .equals(other.inProgressOrders, inProgressOrders) &&
            const DeepCollectionEquality()
                .equals(other.acceptedOrders, acceptedOrders) &&
            const DeepCollectionEquality()
                .equals(other.rejectedOrders, rejectedOrders) &&
            const DeepCollectionEquality().equals(other.allOrders, allOrders) &&
            const DeepCollectionEquality()
                .equals(other.orderedProducts, orderedProducts) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other.orderItems, orderItems));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      getOrderStatus,
      getOrderItemsStatus,
      sendOrderStatus,
      getOrderedProductsStatus,
      const DeepCollectionEquality().hash(inProgressOrders),
      const DeepCollectionEquality().hash(acceptedOrders),
      const DeepCollectionEquality().hash(rejectedOrders),
      const DeepCollectionEquality().hash(allOrders),
      const DeepCollectionEquality().hash(orderedProducts),
      error,
      const DeepCollectionEquality().hash(orderItems));

  @override
  String toString() {
    return 'OrdersState(getOrderStatus: $getOrderStatus, getOrderItemsStatus: $getOrderItemsStatus, sendOrderStatus: $sendOrderStatus, getOrderedProductsStatus: $getOrderedProductsStatus, inProgressOrders: $inProgressOrders, acceptedOrders: $acceptedOrders, rejectedOrders: $rejectedOrders, allOrders: $allOrders, orderedProducts: $orderedProducts, error: $error, orderItems: $orderItems)';
  }
}

/// @nodoc
abstract mixin class $OrdersStateCopyWith<$Res> {
  factory $OrdersStateCopyWith(
          OrdersState value, $Res Function(OrdersState) _then) =
      _$OrdersStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses getOrderStatus,
      Statuses getOrderItemsStatus,
      Statuses sendOrderStatus,
      Statuses getOrderedProductsStatus,
      List<OrdersEntity> inProgressOrders,
      List<OrdersEntity> acceptedOrders,
      List<OrdersEntity> rejectedOrders,
      List<OrdersEntity> allOrders,
      List<ProductEntity> orderedProducts,
      Failure? error,
      List<OrderItemEntity> orderItems});
}

/// @nodoc
class _$OrdersStateCopyWithImpl<$Res> implements $OrdersStateCopyWith<$Res> {
  _$OrdersStateCopyWithImpl(this._self, this._then);

  final OrdersState _self;
  final $Res Function(OrdersState) _then;

  /// Create a copy of OrdersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getOrderStatus = null,
    Object? getOrderItemsStatus = null,
    Object? sendOrderStatus = null,
    Object? getOrderedProductsStatus = null,
    Object? inProgressOrders = null,
    Object? acceptedOrders = null,
    Object? rejectedOrders = null,
    Object? allOrders = null,
    Object? orderedProducts = null,
    Object? error = freezed,
    Object? orderItems = null,
  }) {
    return _then(_self.copyWith(
      getOrderStatus: null == getOrderStatus
          ? _self.getOrderStatus
          : getOrderStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getOrderItemsStatus: null == getOrderItemsStatus
          ? _self.getOrderItemsStatus
          : getOrderItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sendOrderStatus: null == sendOrderStatus
          ? _self.sendOrderStatus
          : sendOrderStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getOrderedProductsStatus: null == getOrderedProductsStatus
          ? _self.getOrderedProductsStatus
          : getOrderedProductsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      inProgressOrders: null == inProgressOrders
          ? _self.inProgressOrders
          : inProgressOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      acceptedOrders: null == acceptedOrders
          ? _self.acceptedOrders
          : acceptedOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      rejectedOrders: null == rejectedOrders
          ? _self.rejectedOrders
          : rejectedOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      allOrders: null == allOrders
          ? _self.allOrders
          : allOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      orderedProducts: null == orderedProducts
          ? _self.orderedProducts
          : orderedProducts // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      orderItems: null == orderItems
          ? _self.orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<OrderItemEntity>,
    ));
  }
}

/// @nodoc

class _OrdersState extends OrdersState {
  const _OrdersState(
      {this.getOrderStatus = Statuses.initial,
      this.getOrderItemsStatus = Statuses.initial,
      this.sendOrderStatus = Statuses.initial,
      this.getOrderedProductsStatus = Statuses.initial,
      final List<OrdersEntity> inProgressOrders = const [],
      final List<OrdersEntity> acceptedOrders = const [],
      final List<OrdersEntity> rejectedOrders = const [],
      final List<OrdersEntity> allOrders = const [],
      final List<ProductEntity> orderedProducts = const [],
      this.error,
      final List<OrderItemEntity> orderItems = const []})
      : _inProgressOrders = inProgressOrders,
        _acceptedOrders = acceptedOrders,
        _rejectedOrders = rejectedOrders,
        _allOrders = allOrders,
        _orderedProducts = orderedProducts,
        _orderItems = orderItems,
        super._();

  @override
  @JsonKey()
  final Statuses getOrderStatus;
  @override
  @JsonKey()
  final Statuses getOrderItemsStatus;
  @override
  @JsonKey()
  final Statuses sendOrderStatus;
  @override
  @JsonKey()
  final Statuses getOrderedProductsStatus;
  final List<OrdersEntity> _inProgressOrders;
  @override
  @JsonKey()
  List<OrdersEntity> get inProgressOrders {
    if (_inProgressOrders is EqualUnmodifiableListView)
      return _inProgressOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_inProgressOrders);
  }

  final List<OrdersEntity> _acceptedOrders;
  @override
  @JsonKey()
  List<OrdersEntity> get acceptedOrders {
    if (_acceptedOrders is EqualUnmodifiableListView) return _acceptedOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_acceptedOrders);
  }

  final List<OrdersEntity> _rejectedOrders;
  @override
  @JsonKey()
  List<OrdersEntity> get rejectedOrders {
    if (_rejectedOrders is EqualUnmodifiableListView) return _rejectedOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rejectedOrders);
  }

  final List<OrdersEntity> _allOrders;
  @override
  @JsonKey()
  List<OrdersEntity> get allOrders {
    if (_allOrders is EqualUnmodifiableListView) return _allOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allOrders);
  }

  final List<ProductEntity> _orderedProducts;
  @override
  @JsonKey()
  List<ProductEntity> get orderedProducts {
    if (_orderedProducts is EqualUnmodifiableListView) return _orderedProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orderedProducts);
  }

  @override
  final Failure? error;
  final List<OrderItemEntity> _orderItems;
  @override
  @JsonKey()
  List<OrderItemEntity> get orderItems {
    if (_orderItems is EqualUnmodifiableListView) return _orderItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orderItems);
  }

  /// Create a copy of OrdersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OrdersStateCopyWith<_OrdersState> get copyWith =>
      __$OrdersStateCopyWithImpl<_OrdersState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OrdersState &&
            (identical(other.getOrderStatus, getOrderStatus) ||
                other.getOrderStatus == getOrderStatus) &&
            (identical(other.getOrderItemsStatus, getOrderItemsStatus) ||
                other.getOrderItemsStatus == getOrderItemsStatus) &&
            (identical(other.sendOrderStatus, sendOrderStatus) ||
                other.sendOrderStatus == sendOrderStatus) &&
            (identical(
                    other.getOrderedProductsStatus, getOrderedProductsStatus) ||
                other.getOrderedProductsStatus == getOrderedProductsStatus) &&
            const DeepCollectionEquality()
                .equals(other._inProgressOrders, _inProgressOrders) &&
            const DeepCollectionEquality()
                .equals(other._acceptedOrders, _acceptedOrders) &&
            const DeepCollectionEquality()
                .equals(other._rejectedOrders, _rejectedOrders) &&
            const DeepCollectionEquality()
                .equals(other._allOrders, _allOrders) &&
            const DeepCollectionEquality()
                .equals(other._orderedProducts, _orderedProducts) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other._orderItems, _orderItems));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      getOrderStatus,
      getOrderItemsStatus,
      sendOrderStatus,
      getOrderedProductsStatus,
      const DeepCollectionEquality().hash(_inProgressOrders),
      const DeepCollectionEquality().hash(_acceptedOrders),
      const DeepCollectionEquality().hash(_rejectedOrders),
      const DeepCollectionEquality().hash(_allOrders),
      const DeepCollectionEquality().hash(_orderedProducts),
      error,
      const DeepCollectionEquality().hash(_orderItems));

  @override
  String toString() {
    return 'OrdersState(getOrderStatus: $getOrderStatus, getOrderItemsStatus: $getOrderItemsStatus, sendOrderStatus: $sendOrderStatus, getOrderedProductsStatus: $getOrderedProductsStatus, inProgressOrders: $inProgressOrders, acceptedOrders: $acceptedOrders, rejectedOrders: $rejectedOrders, allOrders: $allOrders, orderedProducts: $orderedProducts, error: $error, orderItems: $orderItems)';
  }
}

/// @nodoc
abstract mixin class _$OrdersStateCopyWith<$Res>
    implements $OrdersStateCopyWith<$Res> {
  factory _$OrdersStateCopyWith(
          _OrdersState value, $Res Function(_OrdersState) _then) =
      __$OrdersStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses getOrderStatus,
      Statuses getOrderItemsStatus,
      Statuses sendOrderStatus,
      Statuses getOrderedProductsStatus,
      List<OrdersEntity> inProgressOrders,
      List<OrdersEntity> acceptedOrders,
      List<OrdersEntity> rejectedOrders,
      List<OrdersEntity> allOrders,
      List<ProductEntity> orderedProducts,
      Failure? error,
      List<OrderItemEntity> orderItems});
}

/// @nodoc
class __$OrdersStateCopyWithImpl<$Res> implements _$OrdersStateCopyWith<$Res> {
  __$OrdersStateCopyWithImpl(this._self, this._then);

  final _OrdersState _self;
  final $Res Function(_OrdersState) _then;

  /// Create a copy of OrdersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? getOrderStatus = null,
    Object? getOrderItemsStatus = null,
    Object? sendOrderStatus = null,
    Object? getOrderedProductsStatus = null,
    Object? inProgressOrders = null,
    Object? acceptedOrders = null,
    Object? rejectedOrders = null,
    Object? allOrders = null,
    Object? orderedProducts = null,
    Object? error = freezed,
    Object? orderItems = null,
  }) {
    return _then(_OrdersState(
      getOrderStatus: null == getOrderStatus
          ? _self.getOrderStatus
          : getOrderStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getOrderItemsStatus: null == getOrderItemsStatus
          ? _self.getOrderItemsStatus
          : getOrderItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sendOrderStatus: null == sendOrderStatus
          ? _self.sendOrderStatus
          : sendOrderStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getOrderedProductsStatus: null == getOrderedProductsStatus
          ? _self.getOrderedProductsStatus
          : getOrderedProductsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      inProgressOrders: null == inProgressOrders
          ? _self._inProgressOrders
          : inProgressOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      acceptedOrders: null == acceptedOrders
          ? _self._acceptedOrders
          : acceptedOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      rejectedOrders: null == rejectedOrders
          ? _self._rejectedOrders
          : rejectedOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      allOrders: null == allOrders
          ? _self._allOrders
          : allOrders // ignore: cast_nullable_to_non_nullable
              as List<OrdersEntity>,
      orderedProducts: null == orderedProducts
          ? _self._orderedProducts
          : orderedProducts // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      orderItems: null == orderItems
          ? _self._orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<OrderItemEntity>,
    ));
  }
}

// dart format on
