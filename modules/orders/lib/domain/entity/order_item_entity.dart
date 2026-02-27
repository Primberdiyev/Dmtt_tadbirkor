import 'package:common_base/common_base.dart';

class OrderItemEntity extends Equatable {
  const OrderItemEntity({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.productName,
    required this.count,
    required this.order,
    required this.product,
    this.imageUrl,
  });
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String productName;
  final double count;
  final int order;
  final int product;
  final String? imageUrl;

  @override
  List<Object?> get props => [
        id,
        createdAt,
        updatedAt,
        productName,
        count,
        order,
        product,
        imageUrl,
      ];
}
