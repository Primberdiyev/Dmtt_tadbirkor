import 'package:common_base/common_base.dart';
import 'package:home/home.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({
    required HomeRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<List<CategoryEntity>> getCategories() async {
    List<CategoryEntity> result = [];
    final CategoriesResponseDto categories =
        await _remoteDataSource.getCategories();
    for (var category in categories.results) {
      result.add(category.toEntity());
    }
    return result;
  }

  @override
  Future<List<ProductEntity>> getLimitedItems(
    PaginationParams params,
  ) async {
    List<ProductEntity>? result = [];
    final ProductItemsResponseDto items =
        await _remoteDataSource.getLimitedItems(params);
    items.results?.forEach((item) {
      if (item.product != null) {
        final ProductDto product = item.product ?? ProductDto();
        result.add(product.toEntity());
      }
    });

    return result;
  }

  @override
  Future<List<ProductEntity>> getTopProducts(PaginationParams params) async {
    List<ProductEntity>? result = [];
    final TopProductsResponseDto items =
        await _remoteDataSource.getTopProducts(params);
    items.results?.forEach((item) {
      result.add(item.toEntity());
    });

    return result;
  }
}
