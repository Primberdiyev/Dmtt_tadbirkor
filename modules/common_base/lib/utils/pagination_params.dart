import 'package:common_base/common_base.dart';

class PaginationParams extends Equatable {
  const PaginationParams({
    this.page = 1,
    this.pageSize = 5,
    this.category,
    this.orderStatus,
    this.orderId,
  });

  final int page;
  final int pageSize;
  final int? category;
  final OrderStatuses? orderStatus;
  final int? orderId;

  @override
  List<Object?> get props => [
        page,
        pageSize,
        category,
        orderStatus,
        orderId,
      ];

  // PaginationParams copyWith({
  //   int? page,
  //   int? pageSize,
  //   int? category,
  //   OrderStatuses? orderStatus,

  // }) {
  //   return PaginationParams(
  //     page: page ?? this.page,
  //     pageSize: pageSize ?? this.pageSize,
  //     category: category ?? this.category,
  //     orderStatus: orderStatus ?? this.orderStatus,
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'page_size': pageSize,
      if (category != null) 'category': category,
      if (orderStatus != null) 'order_status': orderStatus?.name,
      if (orderId != null) 'order': orderId,
    };
  }
}
