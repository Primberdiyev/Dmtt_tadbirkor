import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:home/objectbox.g.dart';

abstract class HomeLocalDataSource {
  Future<void> initObjectBox();

  void saveUser(UserEntity userModel);

  void clearBox();

  void removeUsers();

  UserEntity? getUserData();

  void removeUser(int id);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  late Store store;

  @override
  Future<void> initObjectBox() async {
    store = await ObjectBoxStore.getInstance();
  }

  @override
  void saveUser(UserEntity userModel) {
    final lastUser = getUserData();
    int userId = userModel.id;
    if (lastUser != null) {
      userId = lastUser.id;
    }
    store.box<UserEntity>().put(userModel.copyWith(
          id: userId,
        ));
  }

  @override
  void clearBox() {
    store.box<UserEntity>().removeAll();
  }

  @override
  UserEntity? getUserData() {
    final users = store.box<UserEntity>().getAll();
    if (users.isNotEmpty) {
      return users.last;
    }
    return null;
  }

  @override
  void removeUsers() {
    store.box<UserEntity>().removeAll();
  }

  @override
  void removeUser(int id) => store.box<UserEntity>().remove(id);
}
