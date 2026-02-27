import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:orders/orders.dart';

class HomeRemoteDataSource {
  const HomeRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;
  final ApiService _apiService;


  Future<CategoriesResponseDto> getCategories() {
    return _apiService.get(
      Endpoints.categories,
      parser: ObjectParser(
        CategoriesResponseDto.fromJson,
      ),
      params: PaginationParams(
        page: 1,
        pageSize: 8,
      ).toJson(),
    );
  }

  Future<ProductItemsResponseDto> getLimitedItems(
    PaginationParams params,
  ) {
    return _apiService.get(
      Endpoints.limitedItems,
      parser: ObjectParser(
        ProductItemsResponseDto.fromJson,
      ),
      params: params.toJson(),
    );
  }

  Future<TopProductsResponseDto> getTopProducts(
    PaginationParams params,
  ) {
    return _apiService.get(
      Endpoints.topProducts,
      parser: ObjectParser(
        TopProductsResponseDto.fromJson,
      ),
      params: params.toJson(),
    );
  }

  Future<SendOrderResponseDto> sendOrders(SendOrderParams params) {
    return _apiService.post(
      Endpoints.orders,
      body: params.toJson(),
      parser: ObjectParser(
        SendOrderResponseDto.fromJson,
      ),
    );
  }
}
