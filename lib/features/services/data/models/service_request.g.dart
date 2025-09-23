// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceRequest_Services _$ServiceRequestFromJson(
  Map<String, dynamic> json,
) => ServiceRequest_Services(
  id: (json['id'] as num?)?.toInt(),
  customerId: (json['customer_id'] as num).toInt(),
  serviceType: json['service_type'] as String,
  city: json['city'] as String,
  region: json['region'] as String,
  additionalInfo: json['additional_info'] as String?,
  preferredDate: json['preferred_date'] == null
      ? null
      : DateTime.parse(json['preferred_date'] as String),
  preferredTime: json['preferred_time'] as String?,
  scheduleType: json['schedule_type'] as String,
  flexibleScheduleDays: (json['flexible_schedule_days'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  flexibleTimeSlots: (json['flexible_time_slots'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  description: json['description'] as String,
  budgetType: json['budget_type'] as String,
  budgetMinHourly: json['budget_min_hourly'] as String?,
  budgetMaxHourly: json['budget_max_hourly'] as String?,
  fixedPriceOffer: json['fixed_price_offer'] as String?,
  preferredQualifications: (json['preferred_qualifications'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  status: json['status'] as String,
  matchedProviderId: (json['matched_provider_id'] as num?)?.toInt(),
  autoExpireAt: json['auto_expire_at'] == null
      ? null
      : DateTime.parse(json['auto_expire_at'] as String),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  attachments: (json['attachments'] as List<dynamic>?)
      ?.map((e) => ServiceRequestAttachment.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ServiceRequestToJson(ServiceRequest_Services instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customer_id': instance.customerId,
      'service_type': instance.serviceType,
      'city': instance.city,
      'region': instance.region,
      'additional_info': instance.additionalInfo,
      'preferred_date': instance.preferredDate?.toIso8601String(),
      'preferred_time': instance.preferredTime,
      'schedule_type': instance.scheduleType,
      'flexible_schedule_days': instance.flexibleScheduleDays,
      'flexible_time_slots': instance.flexibleTimeSlots,
      'description': instance.description,
      'budget_type': instance.budgetType,
      'budget_min_hourly': instance.budgetMinHourly,
      'budget_max_hourly': instance.budgetMaxHourly,
      'fixed_price_offer': instance.fixedPriceOffer,
      'preferred_qualifications': instance.preferredQualifications,
      'status': instance.status,
      'matched_provider_id': instance.matchedProviderId,
      'auto_expire_at': instance.autoExpireAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'attachments': instance.attachments,
    };
