import 'package:json_annotation/json_annotation.dart';

part 'service_category.g.dart';

@JsonSerializable()
class ServiceCategory {
  final int? id;
  final String name;
  final String description;

  @JsonKey(name: 'created_at')
  final DateTime? createdAt; // readonly

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt; // readonly

  ServiceCategory({
    this.id,
    required this.name,
    required this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceCategoryToJson(this);
}