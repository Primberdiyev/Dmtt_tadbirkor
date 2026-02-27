import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:dio/dio.dart';
import 'package:network/network.dart';

class AccountDiModule extends BaseDiModule {
  const AccountDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<LoginLocaleDataSource>(
      () => LoginLocaleDataSource(
        tokensStorage: getIt<TokensStorage>(),
      ),
    );

    getIt.registerFactory<TokenRemoteDataSource>(
      () => TokenRemoteDataSourceImpl(
        dio: getIt<Dio>(instanceName: "authDio"),
      ),
    );

    getIt.registerFactory<LoginRemoteDataSource>(
      () => LoginRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<LoginRepository>(
      () => LoginRepositoryImpl(
        remoteDataSource: getIt<LoginRemoteDataSource>(),
        localeDataSource: getIt<LoginLocaleDataSource>(),
      ),
    );

    getIt.registerFactory<LoginUseCase>(
      () => LoginUseCase(
        repository: getIt<LoginRepository>(),
      ),
    );

    getIt.registerLazySingleton<CheckIsRegisteredUseCase>(
      () => CheckIsRegisteredUseCase(
        repository: getIt<LoginRepository>(),
      ),
    );

    getIt.registerLazySingleton<GetInstallingValueUseCase>(
      () => GetInstallingValueUseCase(
        repository: getIt<LoginRepository>(),
      ),
    );

    getIt.registerLazySingleton<SaveInstallingValueUseCase>(
      () => SaveInstallingValueUseCase(
        repository: getIt<LoginRepository>(),
      ),
    );

    getIt.registerFactory<AuthBloc>(
      () => AuthBloc(
        loginUseCase: getIt<LoginUseCase>(),
        checkIsRegisteredUseCase: getIt<CheckIsRegisteredUseCase>(),
        getInstallingValueUseCase: getIt<GetInstallingValueUseCase>(),
        saveInstallingValueUseCase: getIt<SaveInstallingValueUseCase>(),
      ),
    );
  }
}
