import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:orders/orders.dart';

part 'orders_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class OrdersResponseDto {
  OrdersResponseDto({
    this.count,
    this.next,
    this.previous,
    this.results,
  });
  factory OrdersResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrdersResponseDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final List<OrderDto>? results;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class OrderDto {
  const OrderDto({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.datetime,
    this.deadline,
    this.sequenceNumber,
    this.driveDocumentId,
    this.messageId,
    this.uuid,
    this.orderStatus,
    this.company,
    this.dmtt,
    this.itemsCount,
  });

  factory OrderDto.fromJson(Map<String, dynamic> json) =>
      _$OrderDtoFromJson(json);

  final int? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? datetime;
  final DateTime? deadline;
  final int? sequenceNumber;
  final String? driveDocumentId;
  final String? messageId;
  final String? uuid;
  final String? orderStatus;
  final int? company;
  final int? dmtt;
  final int? itemsCount;
}

extension OrderDtoX on OrderDto {
  OrdersEntity toEntity() {
    return OrdersEntity(
      id: id ?? 0,
      daedLine: deadline,
      orderStatuses: orderStatusFromString(orderStatus),
      sequenceNumber: sequenceNumber ?? 0,
      itemsCount: itemsCount ?? 0,
    );
  }
}
