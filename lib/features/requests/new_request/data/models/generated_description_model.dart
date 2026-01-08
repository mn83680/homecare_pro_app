class GeneratedDescriptionModel {
  final bool success;
  final String? description;
  final String? warning;
  final String? error;

  GeneratedDescriptionModel({
    required this.success,
    this.description,
    this.warning,
    this.error,
  });

  factory GeneratedDescriptionModel.fromJson(Map<String, dynamic> json) {
    return GeneratedDescriptionModel(
      success: json['success'] == true,
      description: json['description'] as String?,
      warning: json['warning'] as String?,
      error: json['error'] as String?,
    );
  }
}
