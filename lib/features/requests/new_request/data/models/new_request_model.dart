// new_request_model.dart

import '../../domain/entities/new_request_entity.dart';

class NewRequestModel extends NewRequestEntity {
  NewRequestModel({
    required super.customerId,
    required super.serviceType,
    required super.city,
    required super.region,
    required super.description,
    required super.budgetType,
    super.additionalInfo,
    super.flexibleScheduleDays,
    super.fixedPriceOffer,
    super.hourlyRateOffer,
    super.preferredDate,
    super.preferredTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'service_type': serviceType,
      'city': city,
      'region': region,
      'description': description,
      'budget_type': budgetType,
      if (additionalInfo != null && additionalInfo!.isNotEmpty) 'additional_info': additionalInfo,
      if (flexibleScheduleDays != null && flexibleScheduleDays!.isNotEmpty)
        'flexible_schedule_days': flexible_schedule_days_to_api(flexibleScheduleDays!),
      if (fixedPriceOffer != null) 'fixed_price_offer': fixedPriceOffer,
      if (hourlyRateOffer != null) 'hourly_rate_offer': hourlyRateOffer,
      if (preferredDate != null && preferredDate!.isNotEmpty) 'preferred_date': preferredDate,
      if (preferredTime != null && preferredTime!.isNotEmpty) 'preferred_time': preferredTime,
    };
  }

  // اجعل الأسماء متوافقة مع API (مثال: lowercase)
  List<String> flexible_schedule_days_to_api(List<String> days) =>
      days.map((d) => d.toLowerCase()).toList();
}

// ‼️ تم حذف كلاس GeneratedDescriptionModel المكرر من هنا ‼️