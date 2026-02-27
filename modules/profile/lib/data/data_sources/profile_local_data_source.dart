import 'package:common_base/common_base.dart';

abstract class ProfileLocalDataSource {
  Future<void> logoutUser();
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  ProfileLocalDataSourceImpl({required TokensStorage storage})
      : _storage = storage;

  final TokensStorage _storage;
  @override
  Future<void> logoutUser() => _storage.clear();
}
