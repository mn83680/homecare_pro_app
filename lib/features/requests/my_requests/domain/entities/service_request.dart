import 'package:equatable/equatable.dart';

class ServiceRequest extends Equatable {
  final int id;
  final String serviceType;
  final String? region;
  final String? city;
  final List<String> flexibleScheduleDays;
  final String status;
  // ✅ الحقل الجديد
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
    required this.offersCount,
    this.createdBy,
    required this.createdAt,
  });

  // ✅ دالة النسخ (مهمة جداً لتحديث العداد لاحقاً)
  ServiceRequest copyWith({
    int? id,
    String? serviceType,
    String? region,
    String? city,
    List<String>? flexibleScheduleDays,
    String? status,
    int? offersCount,
    String? createdBy,
    String? createdAt,
  }) {
    return ServiceRequest(
      id: id ?? this.id,
      serviceType: serviceType ?? this.serviceType,
      region: region ?? this.region,
      city: city ?? this.city,
      flexibleScheduleDays: flexibleScheduleDays ?? this.flexibleScheduleDays,
      status: status ?? this.status,
      offersCount: offersCount ?? this.offersCount,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
      id: json['id'] as int,
      serviceType: json['service_type'] as String,
      region: json['region'] as String?,
      city: json['city'] as String?,
      flexibleScheduleDays:
      List<String>.from(json['flexible_schedule_days'] as List<dynamic>? ?? []),
      status: json['status'] as String,
      offersCount: json['offers_count'] as int? ?? 0,
      createdBy: json['created_by'] as String?,
      createdAt: json['created_at'] as String,
    );
  }

  @override
  List<Object?> get props => [
    id, serviceType, region, city, flexibleScheduleDays, status, offersCount, createdBy, createdAt
  ];
}