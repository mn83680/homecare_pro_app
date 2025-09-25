import '../../domain/entities/offer.dart';

class OfferModel extends Offer {
  const OfferModel({
    required int id,
    required int providerId,
    required String status,
    required String offerType,
    String? fixedPriceOffer,
    String? hourlyRateOffer,
    String? description,
    required String createdAt,
  }) : super(
    id: id,
    providerId: providerId,
    status: status,
    offerType: offerType,
    fixedPriceOffer: fixedPriceOffer,
    hourlyRateOffer: hourlyRateOffer,
    description: description,
    createdAt: createdAt,
  );

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] as int,
      providerId: json['provider_id'] as int,
      status: json['status'] as String,
      offerType: json['offer_type'] as String,
      fixedPriceOffer: json['fixed_price_offer'] as String?,
      hourlyRateOffer: json['hourly_rate_offer'] as String?,
      description: json['description'] as String?,
      createdAt: json['created_at'] as String,
    );
  }
}