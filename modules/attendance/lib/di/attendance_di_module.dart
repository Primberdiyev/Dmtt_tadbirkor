import 'package:attendance/attendance.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class AttendanceDiModule extends BaseDiModule {
  const AttendanceDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<AttendanceRemoteDataSource>(
      () => AttendanceRemoteDataSourceImpl(apiService: getIt<ApiService>()),
    );

    getIt.registerLazySingleton<AttendanceRepository>(
      () => AttendanceRepositoryImpl(
        remoteDataSource: getIt<AttendanceRemoteDataSource>(),
      ),
    );

    getIt.registerLazySingleton<DailyAttendanceUseCase>(
      () => DailyAttendanceUseCase(
        repository: getIt<AttendanceRepository>(),
      ),
    );

    getIt.registerLazySingleton<EnterAttendanceUseCase>(
      () => EnterAttendanceUseCase(
        repository: getIt<AttendanceRepository>(),
      ),
    );

    getIt.registerFactory(
      () => AttendanceBloc(
        dailyAttendanceUseCase: getIt<DailyAttendanceUseCase>(),
        enterAttendanceUseCase: getIt<EnterAttendanceUseCase>(),
      ),
    );
  }
}
