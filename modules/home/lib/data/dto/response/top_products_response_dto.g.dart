// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_products_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopProductsResponseDto _$TopProductsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    TopProductsResponseDto(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => ProductDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TopProductsResponseDtoToJson(
        TopProductsResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
