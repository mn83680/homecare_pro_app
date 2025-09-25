import 'package:equatable/equatable.dart';
import 'package:homecare/features/requests/requests_with_offers/domain/entities/offer.dart';

class ServiceRequest extends Equatable {
  final int id;
  final String serviceType;
  final String? region;
  final String? city;
  final List<String> flexibleScheduleDays;
  final String status;
  // ✅ أضف حقل offersCount هنا
  final int offersCount;
  final String? createdBy;
  final String createdAt;

  const ServiceRequest({
    required this.id,
    required this.serviceType,
    this.region,
    this.city,
    required this.flexibleScheduleDays,
    required this.status,
    // ✅ أضف offersCount هنا
    required this.offersCount,
    this.createdBy,
    required this.createdAt,
  });

  // ✅ قم بتعديل دالة fromJson
  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
      id: json['id'] as int,
      serviceType: json['service_type'] as String,
      region: json['region'] as String?,
      city: json['city'] as String?,
      flexibleScheduleDays: List<String>.from(json['flexible_schedule_days'] as List<dynamic>),
      status: json['status'] as String,
      // ✅ تحليل offers_count من الـ JSON
      offersCount: json['offers_count'] as int,
      createdBy: json['created_by'] as String?,
      createdAt: json['created_at'] as String,
    );
  }

  @override
  List<Object?> get props => [
    id,
    serviceType,
    region,
    city,
    flexibleScheduleDays,
    status,
    offersCount,
    createdBy,
    createdAt,
  ];
}