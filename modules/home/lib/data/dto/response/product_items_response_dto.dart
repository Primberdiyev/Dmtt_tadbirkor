import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';
part 'product_items_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ProductItemsResponseDto {
  ProductItemsResponseDto({
    this.count,
    this.next,
    this.previous,
    this.nextPage,
    this.previousPage,
    this.results,
  });

  factory ProductItemsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProductItemsResponseDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final int? nextPage;
  final int? previousPage;
  final List<ProductItem>? results;
}

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ProductItem {
  ProductItem({this.id, this.product});

  factory ProductItem.fromJson(Map<String, dynamic> json) =>
      _$ProductItemFromJson(json);

  final int? id;
  final ProductDto? product;
}

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ProductDto {
  ProductDto({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.nameRu,
    this.measure,
    this.code,
    this.imageUrl,
    this.sertificateUrl,
    this.price,
    this.rank,
    this.category,
  });
  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);

  final int? id;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final String? name;
  @JsonKey(name: 'name_ru')
  final String? nameRu;
  final String? measure;
  final String? code;
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @JsonKey(name: 'sertificate_url')
  final String? sertificateUrl;
  final int? price;
  final int? rank;
  final int? category;
}

extension ProductDTOx on ProductDto {
  ProductEntity toEntity() {
    return ProductEntity(
      productId: id ?? 0,
      imageUrl: imageUrl ?? '',
      measure: measure ?? '',
      name: name ?? '',
      price: price,
      rank: rank,
      count: 0,
    );
  }
}
