import 'package:home/home.dart';
import 'package:home/objectbox.g.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class ProductEntity {
  ProductEntity({
    required this.productId,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.measure,
    required this.rank,
    required this.count,
    this.id = 0,
  });
  int id;
  final int productId;
  final String imageUrl;
  final String name;
  final int? price;
  final String measure;
  final int? rank;
  final int count;

  ProductEntity copyWith({
    int? productId,
    int? id,
    String? imageUrl,
    String? name,
    int? price,
    String? measure,
    int? rank,
    int? count,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      imageUrl: imageUrl ?? this.imageUrl,
      name: name ?? this.name,
      price: price ?? this.price,
      measure: measure ?? this.measure,
      rank: rank ?? this.rank,
      count: count ?? this.count,
    );
  }

  OrderModel topOrderModel() {
    return OrderModel(
      count: count,
      product: productId,
    );
  }
}
