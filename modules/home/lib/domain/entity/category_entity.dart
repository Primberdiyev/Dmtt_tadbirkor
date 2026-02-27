import 'package:common_base/common_base.dart';

class CategoryEntity extends Equatable {
  const CategoryEntity({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.imageUrl,
  });

  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String name;
  final String imageUrl;

  @override
  List<Object?> get props => [
        id,
        createdAt,
        updatedAt,
        name,
        imageUrl,
      ];
}
