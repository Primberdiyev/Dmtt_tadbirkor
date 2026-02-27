import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:orders/orders.dart';

class OrdersDiModule extends BaseDiModule {
  const OrdersDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<OrdersRemoteDataSource>(
      () => OrdersRemoteDataSourceImpl(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerLazySingleton<OrderLocalDataSource>(
      () => OrderLocalDataSourceImpl(),
    );

    getIt.registerFactory<OrdersRepository>(
      () => OrdersRepositoryImpl(
        remoteDataSource: getIt<OrdersRemoteDataSource>(),
        localDataSource: getIt<OrderLocalDataSource>(),
      ),
    );

    getIt.registerLazySingleton<GetOrdersUseCase>(
      () => GetOrdersUseCase(
        orderRepository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<GetOrderItemsUseCase>(
      () => GetOrderItemsUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<SaveOrderUseCase>(
      () => SaveOrderUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<GetOrderedProductsUseCase>(
      () => GetOrderedProductsUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<DeleteOrderUseCase>(
      () => DeleteOrderUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<SendOrderUseCase>(
      () => SendOrderUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<DeleteAllOrdersUseCase>(
      () => DeleteAllOrdersUseCase(
        repository: getIt<OrdersRepository>(),
      ),
    );

    getIt.registerLazySingleton<OrdersBloc>(
      () => OrdersBloc(
        getOrdersUseCase: getIt<GetOrdersUseCase>(),
        getOrderItemsUseCase: getIt<GetOrderItemsUseCase>(),
        deleteAllOrdersUseCase: getIt<DeleteAllOrdersUseCase>(),
        deleteOrderUseCase: getIt<DeleteOrderUseCase>(),
        getOrderedProductsUseCase: getIt<GetOrderedProductsUseCase>(),
        saveOrderUseCase: getIt<SaveOrderUseCase>(),
        sendOrderUseCase: getIt<SendOrderUseCase>(),
      ),
    );
  }
}
