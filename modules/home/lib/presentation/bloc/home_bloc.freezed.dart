// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeState {
  Statuses get getUserDataStatus;
  Statuses get getCategoryStatus;
  Statuses get getLimitedItemsStatus;
  Statuses get getTopProdcutsStatus;
  Statuses get getMoreLimitedItemsStatus;
  Failure? get error;
  List<CategoryEntity> get categories;
  List<ProductEntity> get limitedItems;
  List<ProductEntity> get filteredTopProducts;
  Map<int, List<ProductEntity>> get topProducts;
  bool get hasMore;
  int get page;
  List<DateTime?> get selectedDates;
  int? get selectedCategoryId;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomeStateCopyWith<HomeState> get copyWith =>
      _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomeState &&
            (identical(other.getUserDataStatus, getUserDataStatus) ||
                other.getUserDataStatus == getUserDataStatus) &&
            (identical(other.getCategoryStatus, getCategoryStatus) ||
                other.getCategoryStatus == getCategoryStatus) &&
            (identical(other.getLimitedItemsStatus, getLimitedItemsStatus) ||
                other.getLimitedItemsStatus == getLimitedItemsStatus) &&
            (identical(other.getTopProdcutsStatus, getTopProdcutsStatus) ||
                other.getTopProdcutsStatus == getTopProdcutsStatus) &&
            (identical(other.getMoreLimitedItemsStatus,
                    getMoreLimitedItemsStatus) ||
                other.getMoreLimitedItemsStatus == getMoreLimitedItemsStatus) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other.categories, categories) &&
            const DeepCollectionEquality()
                .equals(other.limitedItems, limitedItems) &&
            const DeepCollectionEquality()
                .equals(other.filteredTopProducts, filteredTopProducts) &&
            const DeepCollectionEquality()
                .equals(other.topProducts, topProducts) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality()
                .equals(other.selectedDates, selectedDates) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      getUserDataStatus,
      getCategoryStatus,
      getLimitedItemsStatus,
      getTopProdcutsStatus,
      getMoreLimitedItemsStatus,
      error,
      const DeepCollectionEquality().hash(categories),
      const DeepCollectionEquality().hash(limitedItems),
      const DeepCollectionEquality().hash(filteredTopProducts),
      const DeepCollectionEquality().hash(topProducts),
      hasMore,
      page,
      const DeepCollectionEquality().hash(selectedDates),
      selectedCategoryId);

  @override
  String toString() {
    return 'HomeState(getUserDataStatus: $getUserDataStatus, getCategoryStatus: $getCategoryStatus, getLimitedItemsStatus: $getLimitedItemsStatus, getTopProdcutsStatus: $getTopProdcutsStatus, getMoreLimitedItemsStatus: $getMoreLimitedItemsStatus, error: $error, categories: $categories, limitedItems: $limitedItems, filteredTopProducts: $filteredTopProducts, topProducts: $topProducts, hasMore: $hasMore, page: $page, selectedDates: $selectedDates, selectedCategoryId: $selectedCategoryId)';
  }
}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) =
      _$HomeStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses getUserDataStatus,
      Statuses getCategoryStatus,
      Statuses getLimitedItemsStatus,
      Statuses getTopProdcutsStatus,
      Statuses getMoreLimitedItemsStatus,
      Failure? error,
      List<CategoryEntity> categories,
      List<ProductEntity> limitedItems,
      List<ProductEntity> filteredTopProducts,
      Map<int, List<ProductEntity>> topProducts,
      bool hasMore,
      int page,
      List<DateTime?> selectedDates,
      int? selectedCategoryId});
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res> implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? getUserDataStatus = null,
    Object? getCategoryStatus = null,
    Object? getLimitedItemsStatus = null,
    Object? getTopProdcutsStatus = null,
    Object? getMoreLimitedItemsStatus = null,
    Object? error = freezed,
    Object? categories = null,
    Object? limitedItems = null,
    Object? filteredTopProducts = null,
    Object? topProducts = null,
    Object? hasMore = null,
    Object? page = null,
    Object? selectedDates = null,
    Object? selectedCategoryId = freezed,
  }) {
    return _then(_self.copyWith(
      getUserDataStatus: null == getUserDataStatus
          ? _self.getUserDataStatus
          : getUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getCategoryStatus: null == getCategoryStatus
          ? _self.getCategoryStatus
          : getCategoryStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getLimitedItemsStatus: null == getLimitedItemsStatus
          ? _self.getLimitedItemsStatus
          : getLimitedItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getTopProdcutsStatus: null == getTopProdcutsStatus
          ? _self.getTopProdcutsStatus
          : getTopProdcutsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getMoreLimitedItemsStatus: null == getMoreLimitedItemsStatus
          ? _self.getMoreLimitedItemsStatus
          : getMoreLimitedItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      categories: null == categories
          ? _self.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryEntity>,
      limitedItems: null == limitedItems
          ? _self.limitedItems
          : limitedItems // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      filteredTopProducts: null == filteredTopProducts
          ? _self.filteredTopProducts
          : filteredTopProducts // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      topProducts: null == topProducts
          ? _self.topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as Map<int, List<ProductEntity>>,
      hasMore: null == hasMore
          ? _self.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      selectedDates: null == selectedDates
          ? _self.selectedDates
          : selectedDates // ignore: cast_nullable_to_non_nullable
              as List<DateTime?>,
      selectedCategoryId: freezed == selectedCategoryId
          ? _self.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _HomeState extends HomeState {
  const _HomeState(
      {this.getUserDataStatus = Statuses.initial,
      this.getCategoryStatus = Statuses.initial,
      this.getLimitedItemsStatus = Statuses.initial,
      this.getTopProdcutsStatus = Statuses.initial,
      this.getMoreLimitedItemsStatus = Statuses.initial,
      this.error,
      final List<CategoryEntity> categories = const [],
      final List<ProductEntity> limitedItems = const [],
      final List<ProductEntity> filteredTopProducts = const [],
      final Map<int, List<ProductEntity>> topProducts = const {},
      this.hasMore = true,
      this.page = 1,
      final List<DateTime?> selectedDates = const [],
      this.selectedCategoryId})
      : _categories = categories,
        _limitedItems = limitedItems,
        _filteredTopProducts = filteredTopProducts,
        _topProducts = topProducts,
        _selectedDates = selectedDates,
        super._();

  @override
  @JsonKey()
  final Statuses getUserDataStatus;
  @override
  @JsonKey()
  final Statuses getCategoryStatus;
  @override
  @JsonKey()
  final Statuses getLimitedItemsStatus;
  @override
  @JsonKey()
  final Statuses getTopProdcutsStatus;
  @override
  @JsonKey()
  final Statuses getMoreLimitedItemsStatus;
  @override
  final Failure? error;
  final List<CategoryEntity> _categories;
  @override
  @JsonKey()
  List<CategoryEntity> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<ProductEntity> _limitedItems;
  @override
  @JsonKey()
  List<ProductEntity> get limitedItems {
    if (_limitedItems is EqualUnmodifiableListView) return _limitedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_limitedItems);
  }

  final List<ProductEntity> _filteredTopProducts;
  @override
  @JsonKey()
  List<ProductEntity> get filteredTopProducts {
    if (_filteredTopProducts is EqualUnmodifiableListView)
      return _filteredTopProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredTopProducts);
  }

  final Map<int, List<ProductEntity>> _topProducts;
  @override
  @JsonKey()
  Map<int, List<ProductEntity>> get topProducts {
    if (_topProducts is EqualUnmodifiableMapView) return _topProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_topProducts);
  }

  @override
  @JsonKey()
  final bool hasMore;
  @override
  @JsonKey()
  final int page;
  final List<DateTime?> _selectedDates;
  @override
  @JsonKey()
  List<DateTime?> get selectedDates {
    if (_selectedDates is EqualUnmodifiableListView) return _selectedDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedDates);
  }

  @override
  final int? selectedCategoryId;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HomeStateCopyWith<_HomeState> get copyWith =>
      __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HomeState &&
            (identical(other.getUserDataStatus, getUserDataStatus) ||
                other.getUserDataStatus == getUserDataStatus) &&
            (identical(other.getCategoryStatus, getCategoryStatus) ||
                other.getCategoryStatus == getCategoryStatus) &&
            (identical(other.getLimitedItemsStatus, getLimitedItemsStatus) ||
                other.getLimitedItemsStatus == getLimitedItemsStatus) &&
            (identical(other.getTopProdcutsStatus, getTopProdcutsStatus) ||
                other.getTopProdcutsStatus == getTopProdcutsStatus) &&
            (identical(other.getMoreLimitedItemsStatus,
                    getMoreLimitedItemsStatus) ||
                other.getMoreLimitedItemsStatus == getMoreLimitedItemsStatus) &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality()
                .equals(other._limitedItems, _limitedItems) &&
            const DeepCollectionEquality()
                .equals(other._filteredTopProducts, _filteredTopProducts) &&
            const DeepCollectionEquality()
                .equals(other._topProducts, _topProducts) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality()
                .equals(other._selectedDates, _selectedDates) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      getUserDataStatus,
      getCategoryStatus,
      getLimitedItemsStatus,
      getTopProdcutsStatus,
      getMoreLimitedItemsStatus,
      error,
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_limitedItems),
      const DeepCollectionEquality().hash(_filteredTopProducts),
      const DeepCollectionEquality().hash(_topProducts),
      hasMore,
      page,
      const DeepCollectionEquality().hash(_selectedDates),
      selectedCategoryId);

  @override
  String toString() {
    return 'HomeState(getUserDataStatus: $getUserDataStatus, getCategoryStatus: $getCategoryStatus, getLimitedItemsStatus: $getLimitedItemsStatus, getTopProdcutsStatus: $getTopProdcutsStatus, getMoreLimitedItemsStatus: $getMoreLimitedItemsStatus, error: $error, categories: $categories, limitedItems: $limitedItems, filteredTopProducts: $filteredTopProducts, topProducts: $topProducts, hasMore: $hasMore, page: $page, selectedDates: $selectedDates, selectedCategoryId: $selectedCategoryId)';
  }
}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(
          _HomeState value, $Res Function(_HomeState) _then) =
      __$HomeStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses getUserDataStatus,
      Statuses getCategoryStatus,
      Statuses getLimitedItemsStatus,
      Statuses getTopProdcutsStatus,
      Statuses getMoreLimitedItemsStatus,
      Failure? error,
      List<CategoryEntity> categories,
      List<ProductEntity> limitedItems,
      List<ProductEntity> filteredTopProducts,
      Map<int, List<ProductEntity>> topProducts,
      bool hasMore,
      int page,
      List<DateTime?> selectedDates,
      int? selectedCategoryId});
}

/// @nodoc
class __$HomeStateCopyWithImpl<$Res> implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? getUserDataStatus = null,
    Object? getCategoryStatus = null,
    Object? getLimitedItemsStatus = null,
    Object? getTopProdcutsStatus = null,
    Object? getMoreLimitedItemsStatus = null,
    Object? error = freezed,
    Object? categories = null,
    Object? limitedItems = null,
    Object? filteredTopProducts = null,
    Object? topProducts = null,
    Object? hasMore = null,
    Object? page = null,
    Object? selectedDates = null,
    Object? selectedCategoryId = freezed,
  }) {
    return _then(_HomeState(
      getUserDataStatus: null == getUserDataStatus
          ? _self.getUserDataStatus
          : getUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getCategoryStatus: null == getCategoryStatus
          ? _self.getCategoryStatus
          : getCategoryStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getLimitedItemsStatus: null == getLimitedItemsStatus
          ? _self.getLimitedItemsStatus
          : getLimitedItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getTopProdcutsStatus: null == getTopProdcutsStatus
          ? _self.getTopProdcutsStatus
          : getTopProdcutsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      getMoreLimitedItemsStatus: null == getMoreLimitedItemsStatus
          ? _self.getMoreLimitedItemsStatus
          : getMoreLimitedItemsStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      categories: null == categories
          ? _self._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryEntity>,
      limitedItems: null == limitedItems
          ? _self._limitedItems
          : limitedItems // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      filteredTopProducts: null == filteredTopProducts
          ? _self._filteredTopProducts
          : filteredTopProducts // ignore: cast_nullable_to_non_nullable
              as List<ProductEntity>,
      topProducts: null == topProducts
          ? _self._topProducts
          : topProducts // ignore: cast_nullable_to_non_nullable
              as Map<int, List<ProductEntity>>,
      hasMore: null == hasMore
          ? _self.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      selectedDates: null == selectedDates
          ? _self._selectedDates
          : selectedDates // ignore: cast_nullable_to_non_nullable
              as List<DateTime?>,
      selectedCategoryId: freezed == selectedCategoryId
          ? _self.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
