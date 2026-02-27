import 'dart:async';
import 'package:common_base/common_base.dart';
import 'package:home/home.dart';

class GetCategoriesUseCase extends UseCase<List<CategoryEntity>, void> {
  GetCategoriesUseCase({required HomeRepository repository})
      : _repository = repository;

  final HomeRepository _repository;

  @override
  FutureOr<List<CategoryEntity>> makeRequest(void params) =>
      _repository.getCategories();
}
