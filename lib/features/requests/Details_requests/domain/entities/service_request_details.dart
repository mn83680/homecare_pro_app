import 'package:equatable/equatable.dart';

class ServiceRequestDetails extends Equatable {
  final int id;
  final String serviceType;
  final String? city;
  final String? region;
  final String status;
  final String scheduleType;
  final List<String> flexibleScheduleDays;
  final DateTime createdAt;
  final List<String>? flexibleTimeSlots;
  final String? description;
  final String? budgetType;
  final String? budgetMinHourly;
  final String? budgetMaxHourly;
  final String? fixedPriceOffer;
  final String? additionalInfo;
  final List<String>? preferredQualifications;

  // ✅ 1. تمت إضافة هذا الحقل
  final int? matchedProviderId;

  const ServiceRequestDetails({
    required this.id,
    required this.serviceType,
    this.city,
    this.region,
    required this.status,
    required this.scheduleType,
    required this.flexibleScheduleDays,
    required this.createdAt,
    this.flexibleTimeSlots,
    this.description,
    this.budgetType,
    this.budgetMinHourly,
    this.budgetMaxHourly,
    this.fixedPriceOffer,
    this.additionalInfo,
    this.preferredQualifications,
    // ✅ 2. إضافته للكونستركتور
    this.matchedProviderId,
  });

  @override
  List<Object?> get props => [
    id,
    serviceType,
    city,
    region,
    status,
    scheduleType,
    flexibleScheduleDays,
    createdAt,
    flexibleTimeSlots,
    description,
    budgetType,
    budgetMinHourly,
    budgetMaxHourly,
    fixedPriceOffer,
    additionalInfo,
    preferredQualifications,
    // ✅ 3. إضافته للمقارنة
    matchedProviderId,
  ];
}