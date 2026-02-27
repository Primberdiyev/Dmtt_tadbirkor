part of 'home_bloc.dart';

@immutable
@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(Statuses.initial) Statuses getUserDataStatus,
    @Default(Statuses.initial) Statuses getCategoryStatus,
    @Default(Statuses.initial) Statuses getLimitedItemsStatus,
    @Default(Statuses.initial) Statuses getTopProdcutsStatus,
    @Default(Statuses.initial) Statuses getMoreLimitedItemsStatus,
    Failure? error,
    @Default([]) List<CategoryEntity> categories,
    @Default([]) List<ProductEntity> limitedItems,
    @Default([]) List<ProductEntity> filteredTopProducts,
    @Default({}) Map<int, List<ProductEntity>> topProducts,
    @Default(true) bool hasMore,
    @Default(1) int page,
    @Default([]) List<DateTime?> selectedDates,
    int? selectedCategoryId,
  }) = _HomeState;

  const HomeState._();
}
