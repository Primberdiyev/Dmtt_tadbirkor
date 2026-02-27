import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';

part 'top_products_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TopProductsResponseDto {
  const TopProductsResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory TopProductsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TopProductsResponseDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final List<ProductDto>? results;
}
