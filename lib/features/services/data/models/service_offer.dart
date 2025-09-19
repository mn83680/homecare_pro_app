import 'package:json_annotation/json_annotation.dart';

part 'service_offer.g.dart';

@JsonSerializable()
class ServiceOffer {
  final int? id;

  @JsonKey(name: 'requestId')
  final int requestId;

  @JsonKey(name: 'providerId')
  final int providerId;

  final String price;
  final DateTime availableDate;
  final String availableTime;

  @JsonKey(name: 'estimatedDuration')
  final String estimatedDuration;

  final String? materials;
  final String? description;
  final String status; // readonly

  @JsonKey(name: 'auto_expire_at')
  final DateTime? autoExpireAt; // readonly

  @JsonKey(name: 'createdAt')
  final DateTime? createdAt; // readonly

  @JsonKey(name: 'serviceType')
  final String? serviceType; // readonly

  ServiceOffer({
    this.id,
    required this.requestId,
    required this.providerId,
    required this.price,
    required this.availableDate,
    required this.availableTime,
    required this.estimatedDuration,
    this.materials,
    this.description,
    required this.status,
    this.autoExpireAt,
    this.createdAt,
    this.serviceType,
  });

  factory ServiceOffer.fromJson(Map<String, dynamic> json) =>
      _$ServiceOfferFromJson(json);

  get date => null;

  String get title => 'hello';

  Map<String, dynamic> toJson() => _$ServiceOfferToJson(this);
}