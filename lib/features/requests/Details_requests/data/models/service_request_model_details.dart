// lib/features/requests/Details_requests/data/models/service_request_model_details.dart

import '../../domain/entities/service_request_details.dart'; // ✅ تم التعديل

class ServiceRequestModelDetails extends ServiceRequestDetails {
  const ServiceRequestModelDetails({
    required super.id,
    required super.serviceType,
    super.city,
    super.region,
    required super.status,
    required super.scheduleType,
    required super.flexibleScheduleDays,
    required super.createdAt,
    super.flexibleTimeSlots, // ✅ تم التعديل
    super.description,
    super.budgetType,
    super.budgetMinHourly,
    super.budgetMaxHourly,
    super.fixedPriceOffer,
    super.additionalInfo,
    super.preferredQualifications, // ✅ تم التعديل
  });

  factory ServiceRequestModelDetails.fromJson(Map<String, dynamic> json) {
    return ServiceRequestModelDetails(
      id: json['id'] as int,
      serviceType: json['service_type'] as String,
      city: json['city'] as String?,
      region: json['region'] as String?,
      status: json['status'] as String,
      scheduleType: json['schedule_type'] as String? ?? 'flexible',
      flexibleScheduleDays: (json['flexible_schedule_days'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] as String),
      flexibleTimeSlots: (json['flexible_time_slots'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(), // ✅ لا يوجد تغيير هنا
      description: json['description'] as String?,
      budgetType: json['budget_type'] as String?,
      budgetMinHourly: json['budget_min_hourly'] as String?,
      budgetMaxHourly: json['budget_max_hourly'] as String?,
      fixedPriceOffer: json['fixed_price_offer'] as String?,
      additionalInfo: json['additional_info'] as String?,
      preferredQualifications: (json['preferred_qualifications'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(), // ✅ لا يوجد تغيير هنا
    );
  }
}