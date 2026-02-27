import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';

part 'send_order_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendOrderRequestDto {
  const SendOrderRequestDto({
    required this.deadline,
    required this.items,
  });

  final String deadline;
  final List<SendOrderParams> items;
}
