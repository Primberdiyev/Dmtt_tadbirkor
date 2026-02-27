import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:orders/orders.dart';

part 'order_items_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class OrderItemsResponseDto {
  const OrderItemsResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.nextPage,
    required this.previousPage,
    required this.results,
  });

  factory OrderItemsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderItemsResponseDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final int? nextPage;
  final int? previousPage;
  final List<OrderItemDto>? results;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class OrderItemDto extends Equatable {
  const OrderItemDto({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.productName,
    required this.count,
    required this.order,
    required this.product,
  });

  factory OrderItemDto.fromJson(Map<String, dynamic> json) =>
      _$OrderItemDtoFromJson(json);

  final int? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? productName;
  final double? count;
  final int? order;
  final ProductDto? product;

  @override
  List<Object?> get props => [
        id,
        createdAt,
        updatedAt,
        productName,
        count,
        order,
        product,
      ];
}

@JsonSerializable(fieldRename: FieldRename.snake)
class ProductDto extends Equatable {
  const ProductDto({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.nameRu,
    required this.measure,
    required this.code,
    required this.imageUrl,
    required this.sertificateUrl,
    required this.price,
    required this.rank,
    required this.category,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);

  final int? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? name;
  final String? nameRu;
  final String? measure;
  final String? code;
  final String? imageUrl;
  final String? sertificateUrl;
  final double? price;
  final int? rank;
  final int? category;

  @override
  List<Object?> get props => [
        id,
        createdAt,
        updatedAt,
        name,
        nameRu,
        measure,
        code,
        imageUrl,
        sertificateUrl,
        price,
        rank,
        category,
      ];
}

extension OrderItemDtoX on OrderItemDto {
  OrderItemEntity toEntity() {
    return OrderItemEntity(
      id: id ?? 0,
      count: count ?? 0,
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      order: order ?? 0,
      product: product?.id ?? 0,
      productName: productName ?? product?.name ?? '',
      imageUrl: product?.imageUrl,
    );
  }
}
