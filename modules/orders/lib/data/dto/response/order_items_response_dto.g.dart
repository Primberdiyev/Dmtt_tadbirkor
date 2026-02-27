// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_items_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemsResponseDto _$OrderItemsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    OrderItemsResponseDto(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      nextPage: (json['next_page'] as num?)?.toInt(),
      previousPage: (json['previous_page'] as num?)?.toInt(),
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => OrderItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderItemsResponseDtoToJson(
        OrderItemsResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'next_page': instance.nextPage,
      'previous_page': instance.previousPage,
      'results': instance.results,
    };

OrderItemDto _$OrderItemDtoFromJson(Map<String, dynamic> json) => OrderItemDto(
      id: (json['id'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      productName: json['product_name'] as String?,
      count: (json['count'] as num?)?.toDouble(),
      order: (json['order'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : ProductDto.fromJson(json['product'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderItemDtoToJson(OrderItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'product_name': instance.productName,
      'count': instance.count,
      'order': instance.order,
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
      price: (json['price'] as num?)?.toDouble(),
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
