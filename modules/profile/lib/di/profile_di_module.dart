import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:network/network.dart';
import 'package:profile/profile.dart';

class ProfileDiModule extends BaseDiModule {
  const ProfileDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(
        apiService: getIt<ApiService>(),
      ),
    );
    getIt.registerLazySingleton<ProfileLocalDataSource>(
      () => ProfileLocalDataSourceImpl(
        storage: getIt<TokensStorage>(),
      ),
    );
    getIt.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(
        remoteDataSource: getIt<ProfileRemoteDataSource>(),
        profileLocalDataSource: getIt<ProfileLocalDataSource>(),
        homeLocalDataSource: getIt<HomeLocalDataSource>(),
      ),
    );
    getIt.registerLazySingleton<GetUserInfoUseCase>(
      () => GetUserInfoUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );
    getIt.registerLazySingleton(
      () => LogoutUserUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );

    getIt.registerLazySingleton(
      () => UpdateUserDataUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );

    getIt.registerLazySingleton<ProfileBloc>(
      () => ProfileBloc(
        getUserDataUseCase: getIt<GetUserInfoUseCase>(),
        logoutUserUseCase: getIt<LogoutUserUseCase>(),
        updateUserDataUseCase: getIt<UpdateUserDataUseCase>(),
      ),
    );
  }
}
