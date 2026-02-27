import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:home/home.dart';

class GetLimitedItemsUseCase
    extends UseCase<List<ProductEntity>, PaginationParams> {
  GetLimitedItemsUseCase({required HomeRepository repository})
      : _repository = repository;
  final HomeRepository _repository;
  @override
  FutureOr<List<ProductEntity>> makeRequest(PaginationParams params) =>
      _repository.getLimitedItems(params);
}
