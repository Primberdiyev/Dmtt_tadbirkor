part of 'home_bloc.dart';

@immutable
abstract class HomeEvent {
  const HomeEvent();
}

//class GetUserDataEvent extends HomeEvent {}

class GetCategoriesEvent extends HomeEvent {}

class GetLimitedItemsEvent extends HomeEvent {
  const GetLimitedItemsEvent({
    this.initial = true,
    this.pageSize = 5,
  });
  final bool initial;
  final int pageSize;
}

class GetTopProductsEvent extends HomeEvent {
  const GetTopProductsEvent({
    required this.category,
    this.pageSize = 5,
  });
  final int category;
  final int pageSize;
}
