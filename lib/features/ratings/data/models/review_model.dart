class ReviewModel {
  final int? id; // ✅ أضيف للتعامل مع التعديل والحذف
  final int customerId;
  final int rating;
  final String reviewText;
  final int providerId;
  final int requestId;
  final String? createdAt; // ✅ أضيف لعرض التاريخ

  ReviewModel({
    this.id,
    required this.customerId,
    required this.rating,
    required this.reviewText,
    required this.providerId,
    required this.requestId,
    this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as int?,
      customerId: json['customer_id'] as int,
      rating: json['rating'] as int,
      reviewText: json['review_text'] as String,
      providerId: json['provider_id'] as int,
      requestId: json['request_id'] as int,
      createdAt: json['created_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'customer_id': customerId,
      'rating': rating,
      'review_text': reviewText,
      'provider_id': providerId,
      'request_id': requestId,
    };
  }
}