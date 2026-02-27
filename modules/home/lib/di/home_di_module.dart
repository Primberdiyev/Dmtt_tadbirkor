import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';

class HomeDiModule extends BaseDiModule {
  const HomeDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(
        remoteDataSource: getIt<HomeRemoteDataSource>(),
      ),
    );

    getIt.registerLazySingleton<GetCategoriesUseCase>(
      () => GetCategoriesUseCase(
        repository: getIt<HomeRepository>(),
      ),
    );

    getIt.registerLazySingleton<GetLimitedItemsUseCase>(
      () => GetLimitedItemsUseCase(
        repository: getIt<HomeRepository>(),
      ),
    );

    getIt.registerLazySingleton<GetTopProductsUseCase>(
      () => GetTopProductsUseCase(
        repository: getIt<HomeRepository>(),
      ),
    );

    getIt.registerFactory<HomeBloc>(
      () => HomeBloc(
        getCategoriesUseCase: getIt<GetCategoriesUseCase>(),
        getLimitedItemsUseCase: getIt<GetLimitedItemsUseCase>(),
        getTopProductsUseCase: getIt<GetTopProductsUseCase>(),
      ),
    );
  }
}
