// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersResponseDto _$OrdersResponseDtoFromJson(Map<String, dynamic> json) =>
    OrdersResponseDto(
      count: (json['count'] as num?)?.toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
          ?.map((e) => OrderDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrdersResponseDtoToJson(OrdersResponseDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };

OrderDto _$OrderDtoFromJson(Map<String, dynamic> json) => OrderDto(
      id: (json['id'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      datetime: json['datetime'] == null
          ? null
          : DateTime.parse(json['datetime'] as String),
      deadline: json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String),
      sequenceNumber: (json['sequence_number'] as num?)?.toInt(),
      driveDocumentId: json['drive_document_id'] as String?,
      messageId: json['message_id'] as String?,
      uuid: json['uuid'] as String?,
      orderStatus: json['order_status'] as String?,
      company: (json['company'] as num?)?.toInt(),
      dmtt: (json['dmtt'] as num?)?.toInt(),
      itemsCount: (json['items_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderDtoToJson(OrderDto instance) => <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'datetime': instance.datetime?.toIso8601String(),
      'deadline': instance.deadline?.toIso8601String(),
      'sequence_number': instance.sequenceNumber,
      'drive_document_id': instance.driveDocumentId,
      'message_id': instance.messageId,
      'uuid': instance.uuid,
      'order_status': instance.orderStatus,
      'company': instance.company,
      'dmtt': instance.dmtt,
      'items_count': instance.itemsCount,
    };
