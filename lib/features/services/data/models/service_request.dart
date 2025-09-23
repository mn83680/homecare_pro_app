import 'package:json_annotation/json_annotation.dart';
import 'service_request_attachment.dart';

part 'service_request.g.dart';

@JsonSerializable()
class ServiceRequest_Services {
  final int? id;

  @JsonKey(name: 'customer_id')
  final int customerId;

  @JsonKey(name: 'service_type')
  final String serviceType;

  final String city;
  final String region;

  @JsonKey(name: 'additional_info')
  final String? additionalInfo;

  @JsonKey(name: 'preferred_date')
  final DateTime? preferredDate;

  @JsonKey(name: 'preferred_time')
  final String? preferredTime;

  @JsonKey(name: 'schedule_type')
  final String scheduleType; // "specific" أو "flexible"

  @JsonKey(name: 'flexible_schedule_days')
  final List<String>? flexibleScheduleDays;

  @JsonKey(name: 'flexible_time_slots')
  final List<String>? flexibleTimeSlots;

  final String description;

  @JsonKey(name: 'budget_type')
  final String budgetType; // "hourly" أو "fixed"

  @JsonKey(name: 'budget_min_hourly')
  final String? budgetMinHourly;

  @JsonKey(name: 'budget_max_hourly')
  final String? budgetMaxHourly;

  @JsonKey(name: 'fixed_price_offer')
  final String? fixedPriceOffer;

  @JsonKey(name: 'preferred_qualifications')
  final List<String>? preferredQualifications;

  final String status; // readonly

  @JsonKey(name: 'matched_provider_id')
  final int? matchedProviderId; // readonly

  @JsonKey(name: 'auto_expire_at')
  final DateTime? autoExpireAt; // readonly

  @JsonKey(name: 'created_at')
  final DateTime? createdAt; // readonly

  final List<ServiceRequestAttachment>? attachments; // readonly

  ServiceRequest_Services({
    this.id,
    required this.customerId,
    required this.serviceType,
    required this.city,
    required this.region,
    this.additionalInfo,
    this.preferredDate,
    this.preferredTime,
    required this.scheduleType,
    this.flexibleScheduleDays,
    this.flexibleTimeSlots,
    required this.description,
    required this.budgetType,
    this.budgetMinHourly,
    this.budgetMaxHourly,
    this.fixedPriceOffer,
    this.preferredQualifications,
    required this.status,
    this.matchedProviderId,
    this.autoExpireAt,
    this.createdAt,
    this.attachments,
  });

  factory ServiceRequest_Services.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestFromJson(json);

  get location => null;

  get time => null;

  get date => null;

  Map<String, dynamic> toJson() => _$ServiceRequestToJson(this);
}