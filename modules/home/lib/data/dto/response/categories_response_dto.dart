import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/data/dto/response/category_dto.dart';

part 'categories_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CategoriesResponseDto {
  CategoriesResponseDto({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });
  factory CategoriesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseDtoFromJson(json);
  final int? count;
  final String? next;
  final String? previous;
  final List<CategoryDto> results;

  Map<String, dynamic> toJson() => _$CategoriesResponseDtoToJson(this);
}
