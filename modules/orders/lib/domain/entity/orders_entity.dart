import 'package:common_base/common_base.dart';

class OrdersEntity extends Equatable {
  const OrdersEntity({
    required this.id,
    required this.daedLine,
    required this.orderStatuses,
    required this.sequenceNumber,
    required this.itemsCount,
  });

  final int id;
  final DateTime? daedLine;
  final OrderStatuses orderStatuses;
  final int sequenceNumber;
  final int  itemsCount;

  @override
  List<Object?> get props => [
        id,
        daedLine,
        orderStatuses,
        sequenceNumber,
        itemsCount,
      ];
}
