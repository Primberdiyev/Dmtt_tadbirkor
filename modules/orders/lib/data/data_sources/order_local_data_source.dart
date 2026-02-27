import 'package:common_base/common_base.dart';
import 'package:home/home.dart';
import 'package:home/objectbox.g.dart';

abstract class OrderLocalDataSource {
  void removeOrder(int id);

  List<ProductEntity> getOrders();

  void saveOrder(ProductEntity orderModel);

  void removeOrders();

  ProductEntity? getOrderById(int id);

  Future<void> initObjectBox();
}

class OrderLocalDataSourceImpl implements OrderLocalDataSource {
  late Store store;

  @override
  Future<void> initObjectBox() async {
    store = await ObjectBoxStore.getInstance();
  }

  @override
  ProductEntity? getOrderById(int id) {
    final box = store.box<ProductEntity>();
    final query = box.query(ProductEntity_.productId.equals(id)).build();
    final existingOrder = query.findFirst();
    query.close();
    if (existingOrder != null) {
      return existingOrder;
    }
    return null;
  }

  @override
  List<ProductEntity> getOrders() {
    return store.box<ProductEntity>().getAll();
  }

  @override
  void removeOrder(int id) {
    store.box<ProductEntity>().remove(id);
  }

  @override
  void removeOrders() {
    store.box<ProductEntity>().removeAll();
  }

  @override
  void saveOrder(ProductEntity orderModel) {
    final checkedOrder = getOrderById(orderModel.productId);
    if (checkedOrder != null) {
      final newOrder = checkedOrder.copyWith(
        id: checkedOrder.id,
        productId: orderModel.productId,
        count: orderModel.count + checkedOrder.count,
      );
      store.box<ProductEntity>().put(newOrder);
    } else {
      store.box<ProductEntity>().put(orderModel);
    }
  }
}
