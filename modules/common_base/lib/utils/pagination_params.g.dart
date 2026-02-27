// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginationParams _$PaginationParamsFromJson(Map<String, dynamic> json) =>
    PaginationParams(
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['page_size'] as num?)?.toInt() ?? 5,
      category: (json['category'] as num?)?.toInt(),
      orderStatus: json['order_status'] as String?,
    );

Map<String, dynamic> _$PaginationParamsToJson(PaginationParams instance) =>
    <String, dynamic>{
      'page': instance.page,
      'page_size': instance.pageSize,
      if (instance.category != null) 'category': instance.category,
      if (instance.orderStatus != null) 'order_status': instance.orderStatus,
    };
