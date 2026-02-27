class SendOrderParams {
  const SendOrderParams({
    required this.deadline,
    required this.items,
  });
  factory SendOrderParams.fromJson(Map<String, dynamic> json) {
    return SendOrderParams(
      deadline: json['deadline'] as String,
      items: (json['items'] as List)
          .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  final String deadline;
  final List<OrderModel> items;

  Map<String, dynamic> toJson() => {
        'deadline': deadline,
        'items': items.map((item) => item.toJson()).toList(),
      };
}

class OrderModel {
  OrderModel({
    required this.count,
    required this.product,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      count: json['count'] as int,
      product: json['order'] as int,
    );
  }

  final int count;
  final int product;

  Map<String, dynamic> toJson() => {
        'count': count,
        'product': product,
      };
}
