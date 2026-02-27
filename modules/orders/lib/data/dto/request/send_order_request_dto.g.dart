// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_order_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendOrderRequestDto _$SendOrderRequestDtoFromJson(Map<String, dynamic> json) =>
    SendOrderRequestDto(
      deadline: json['deadline'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => SendOrderParams.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SendOrderRequestDtoToJson(
        SendOrderRequestDto instance) =>
    <String, dynamic>{
      'deadline': instance.deadline,
      'items': instance.items,
    };
