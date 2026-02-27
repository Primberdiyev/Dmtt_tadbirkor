import 'package:common_base/common_base.dart';
import 'package:home/home.dart';

abstract interface class HomeRepository {
  // Future<UserEntity> getUserData();

  Future<List<CategoryEntity>> getCategories();

  Future<List<ProductEntity>> getLimitedItems(
    PaginationParams params,
  );

  Future<List<ProductEntity>> getTopProducts(
    PaginationParams params,
  );
}
