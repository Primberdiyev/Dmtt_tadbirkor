import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:home/home.dart';
part 'category_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CategoryDto {
  CategoryDto({
    required this.id,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.imageUrl,
    this.rank,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDtoFromJson(json);
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? name;
  final String? imageUrl;
  final int? rank;

  Map<String, dynamic> toJson() => _$CategoryDtoToJson(this);
}

extension CategoryDtoX on CategoryDto {
  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      name: name ?? '',
      imageUrl: imageUrl ?? '',
    );
  }
}
