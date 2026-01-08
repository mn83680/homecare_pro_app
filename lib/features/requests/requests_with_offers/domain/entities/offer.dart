import 'package:equatable/equatable.dart';

class Offer extends Equatable {
  final int id;
  final int? requestId; // موجود في الـ API
  final int providerId;
  final String status;
  // ⚠️ تم التعديل ليطابق الـ API
  final String price;
  final String? availableDate;
  final String? estimatedDuration;
  final String? description;
  final String? createdAt; // الـ API قد يرجعه باسم created_at أو لا يرجعه، سنحتاطه

  const Offer({
    required this.id,
    this.requestId,
    required this.providerId,
    required this.status,
    required this.price,
    this.availableDate,
    this.estimatedDuration,
    this.description,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    requestId,
    providerId,
    status,
    price,
    availableDate,
    estimatedDuration,
    description,
    createdAt,
  ];
}