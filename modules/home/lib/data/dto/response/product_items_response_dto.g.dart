// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_items_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductItemsResponseDto _$ProductItemsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ProductItemsResponseDto(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      nextPage: (json['next_page'] as num?)?.toInt(),
      previousPage: (json['previous_page'] as num?)?.toInt(),
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => ProductItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductItemsResponseDtoToJson(
        ProductItemsResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'next_page': instance.nextPage,
      'previous_page': instance.previousPage,
      'results': instance.results,
    };

ProductItem _$ProductItemFromJson(Map<String, dynamic> json) => ProductItem(
      id: (json['id'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : ProductDto.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductItemToJson(ProductItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product': instance.product,
    };

ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => ProductDto(
      id: (json['id'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      name: json['name'] as String?,
      nameRu: json['name_ru'] as String?,
      measure: json['measure'] as String?,
      code: json['code'] as String?,
      imageUrl: json['image_url'] as String?,
      sertificateUrl: json['sertificate_url'] as String?,
      price: (json['price'] as num?)?.toInt(),
      rank: (json['rank'] as num?)?.toInt(),
      category: (json['category'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductDtoToJson(ProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'name': instance.name,
      'name_ru': instance.nameRu,
      'measure': instance.measure,
      'code': instance.code,
      'image_url': instance.imageUrl,
      'sertificate_url': instance.sertificateUrl,
      'price': instance.price,
      'rank': instance.rank,
      'category': instance.category,
    };
