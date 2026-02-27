import 'package:freezed_annotation/freezed_annotation.dart';
part 'send_order_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendOrderResponseDto {
  const SendOrderResponseDto({required this.deadline});

  factory SendOrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SendOrderResponseDtoFromJson(json);

  final String? deadline;
}
