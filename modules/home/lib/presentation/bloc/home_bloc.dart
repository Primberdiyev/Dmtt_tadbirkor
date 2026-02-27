import 'dart:async';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc({
    required GetCategoriesUseCase getCategoriesUseCase,
    required GetLimitedItemsUseCase getLimitedItemsUseCase,
    required GetTopProductsUseCase getTopProductsUseCase,
  })  : _getCategoriesUseCase = getCategoriesUseCase,
        _getLimitedItemsUseCase = getLimitedItemsUseCase,
        _getTopProductsUseCase = getTopProductsUseCase,
        super(HomeState()) {
    on<GetCategoriesEvent>(_getCategories);
    on<GetLimitedItemsEvent>(
      _getLimitedItems,
      transformer: droppable(),
    );
    on<GetTopProductsEvent>(getTopProductsEvent);
  }
  final GetCategoriesUseCase _getCategoriesUseCase;
  final GetLimitedItemsUseCase _getLimitedItemsUseCase;
  final GetTopProductsUseCase _getTopProductsUseCase;

  Future<void> _getCategories(
    GetCategoriesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        getCategoryStatus: Statuses.loading,
      ),
    );
    final result = await _getCategoriesUseCase(EmptyUseCaseParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          getCategoryStatus: Statuses.error,
        ),
      ),
      onSuccess: (categories) => emit(
        state.copyWith(
          categories: categories,
          getCategoryStatus: Statuses.success,
          selectedCategoryId: categories.first.id,
        ),
      ),
    );
    add(GetTopProductsEvent(category: state.categories.first.id));
  }

  Future<void> _getLimitedItems(
    GetLimitedItemsEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (!state.hasMore) return;

    if (event.initial) {
      emit(
        state.copyWith(
          getLimitedItemsStatus: Statuses.loading,
        ),
      );
    } else {
      emit(
        state.copyWith(
          getMoreLimitedItemsStatus: Statuses.loading,
        ),
      );
    }

    final params = PaginationParams(
      page: state.page,
      pageSize: event.pageSize,
      category: null,
    );
    final result = await _getLimitedItemsUseCase(params);
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          getLimitedItemsStatus: Statuses.error,
        ),
      ),
      onSuccess: (items) {
        if (event.initial) {
          final newList = items;
          emit(
            state.copyWith(
              getLimitedItemsStatus: Statuses.success,
              limitedItems: newList,
              hasMore: items.length == params.pageSize,
            ),
          );
        } else {
          final newList = [...state.limitedItems, ...items];
          emit(
            state.copyWith(
              getMoreLimitedItemsStatus: Statuses.success,
              limitedItems: newList,
              page: state.page + 1,
              hasMore: items.length == params.pageSize,
            ),
          );
        }
      },
    );
  }

  Future<void> getTopProductsEvent(
    GetTopProductsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        getTopProdcutsStatus: Statuses.loading,
      ),
    );
    if (state.topProducts.containsKey(event.category)) {
      final List<ProductEntity> filteredList =
          state.topProducts[event.category] ?? [];
      emit(
        state.copyWith(
          filteredTopProducts: filteredList,
          getTopProdcutsStatus: Statuses.success,
          selectedCategoryId: event.category,
        ),
      );
      return;
    }

    final PaginationParams params = PaginationParams(
      category: event.category,
      pageSize: event.pageSize,
    );
    final result = await _getTopProductsUseCase(params);
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(getTopProdcutsStatus: Statuses.error),
      ),
      onSuccess: (items) {
        final topProducts =
            Map<int, List<ProductEntity>>.from(state.topProducts);
        topProducts[event.category] = items;
        emit(
          state.copyWith(
            getTopProdcutsStatus: Statuses.success,
            topProducts: topProducts,
            filteredTopProducts: items,
            selectedCategoryId: event.category,
          ),
        );
      },
    );
  }
}
