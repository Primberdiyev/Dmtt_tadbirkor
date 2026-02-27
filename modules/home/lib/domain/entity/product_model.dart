import 'package:common_base/common_base.dart';

class ProductModel {
  const ProductModel({
    required this.title,
    required this.imagePath,
    this.amount,
    this.price,
    this.servicer,
    this.category,
  });
  final String title;
  final AssetGenImage imagePath;
  final int? amount;
  final int? price;
  final String? servicer;
  final String? category;
}
