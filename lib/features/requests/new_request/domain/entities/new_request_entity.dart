class NewRequestEntity {
  final int customerId;
  final String serviceType;
  final String city;
  final String region;
  final String description;
  final String budgetType; // 'fixed' أو 'hourly'
  final String? additionalInfo;
  final List<String>? flexibleScheduleDays;
  final double? fixedPriceOffer;
  final double? hourlyRateOffer;
  final String? preferredDate; // 'YYYY-MM-DD'
  final String? preferredTime; // 'HH:mm'

  NewRequestEntity({
    required this.customerId,
    required this.serviceType,
    required this.city,
    required this.region,
    required this.description,
    required this.budgetType,
    this.additionalInfo,
    this.flexibleScheduleDays,
    this.fixedPriceOffer,
    this.hourlyRateOffer,
    this.preferredDate,
    this.preferredTime,
  });
}
