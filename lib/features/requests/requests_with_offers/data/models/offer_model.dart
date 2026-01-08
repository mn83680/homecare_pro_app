import '../../domain/entities/offer.dart';

class OfferModel extends Offer {
  const OfferModel({
    required super.id,
    super.requestId,
    required super.providerId,
    required super.status,
    required super.price,
    super.availableDate,
    super.estimatedDuration,
    super.description,
    super.createdAt,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] as int,
      requestId: json['requestId'] as int?,
      providerId: json['providerId'] as int,
      // - ServiceOffer definition
      price: json['price'] as String? ?? '0',
      status: json['status'] as String? ?? 'pending',
      availableDate: json['availableDate'] as String?,
      estimatedDuration: json['estimatedDuration'] as String?,
      description: json['description'] as String?,
      createdAt: json['createdAt'] as String?,
    );
  }
}