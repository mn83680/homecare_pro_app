// lib/features/requests/my_requests/data/models/service_request_model.dart

import '../../domain/entities/service_request.dart';

class ServiceRequestModel extends ServiceRequest {
  const ServiceRequestModel({
    required super.id,
    required super.serviceType,
    super.city,
    super.region,
    required super.status,
    required super.flexibleScheduleDays,
    required super.offersCount, // ✅ تم إضافة offersCount هنا
    required super.createdAt,
  });

  factory ServiceRequestModel.fromJson(Map<String, dynamic> json) {
    return ServiceRequestModel(
      id: json['id'] as int,
      serviceType: json['service_type'] as String,
      city: json['city'] as String?,
      region: json['region'] as String?,
      status: json['status'] as String,
      flexibleScheduleDays: (json['flexible_schedule_days'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      // ✅ حل مشكلة offersCount
      offersCount: json['offers_count'] as int? ?? 0,
      // ✅ حل مشكلة نوع البيانات
      createdAt: json['created_at'] as String,
    );
  }
}