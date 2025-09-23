// lib/features/requests/my_requests/domain/entities/service_request_details.dart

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
  final List<String>? flexibleTimeSlots; // ✅ تم التعديل
  final String? description;
  final String? budgetType;
  final String? budgetMinHourly;
  final String? budgetMaxHourly;
  final String? fixedPriceOffer;
  final String? additionalInfo;
  final List<String>? preferredQualifications; // ✅ تم التعديل
  // ...

  const ServiceRequestDetails({
    required this.id,
    required this.serviceType,
    this.city,
    this.region,
    required this.status,
    required this.scheduleType,
    required this.flexibleScheduleDays,
    required this.createdAt,
    this.flexibleTimeSlots, // ✅ تم التعديل
    this.description,
    this.budgetType,
    this.budgetMinHourly,
    this.budgetMaxHourly,
    this.fixedPriceOffer,
    this.additionalInfo,
    this.preferredQualifications, // ✅ تم التعديل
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
  ];
}