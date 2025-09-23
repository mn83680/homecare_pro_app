// lib/features/requests/Details_requests/domain/entities/offer.dart

import 'package:equatable/equatable.dart';

class Offer extends Equatable {
  final int id;
  final int providerId;
  final String status;
  final String offerType;
  final String? fixedPriceOffer;
  final String? hourlyRateOffer;
  final String? description;
  final String createdAt;

  const Offer({
    required this.id,
    required this.providerId,
    required this.status,
    required this.offerType,
    this.fixedPriceOffer,
    this.hourlyRateOffer,
    this.description,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    providerId,
    status,
    offerType,
    fixedPriceOffer,
    hourlyRateOffer,
    description,
    createdAt,
  ];
}