class AiDraftModel {
  final String serviceType;
  final String problemDescription;
  final String riskLevel;
  final String budgetEstimate;
  final String recommendedTime;
  final Map<String, dynamic> extraDetails;

  AiDraftModel({
    required this.serviceType,
    required this.problemDescription,
    required this.riskLevel,
    required this.budgetEstimate,
    required this.recommendedTime,
    required this.extraDetails,
  });

  factory AiDraftModel.fromJson(Map<String, dynamic> json) {
    return AiDraftModel(
      serviceType: json['service_type']?.toString() ?? '',
      problemDescription: json['problem_description']?.toString() ?? '',
      riskLevel: json['risk_level']?.toString() ?? 'LOW',
      budgetEstimate: json['budget_estimate']?.toString() ?? '',
      recommendedTime: json['recommended_time']?.toString() ?? '',
      // التعامل بحذر مع extra_details سواء جاءت كـ Map أو String
      extraDetails: json['extra_details'] is Map
          ? Map<String, dynamic>.from(json['extra_details'])
          : {},
    );
  }
}