// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceOffer _$ServiceOfferFromJson(Map<String, dynamic> json) => ServiceOffer(
  id: (json['id'] as num?)?.toInt(),
  requestId: (json['requestId'] as num).toInt(),
  providerId: (json['providerId'] as num).toInt(),
  price: json['price'] as String,
  availableDate: DateTime.parse(json['availableDate'] as String),
  availableTime: json['availableTime'] as String,
  estimatedDuration: json['estimatedDuration'] as String,
  materials: json['materials'] as String?,
  description: json['description'] as String?,
  status: json['status'] as String,
  autoExpireAt: json['auto_expire_at'] == null
      ? null
      : DateTime.parse(json['auto_expire_at'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  serviceType: json['serviceType'] as String?,
);

Map<String, dynamic> _$ServiceOfferToJson(ServiceOffer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'requestId': instance.requestId,
      'providerId': instance.providerId,
      'price': instance.price,
      'availableDate': instance.availableDate.toIso8601String(),
      'availableTime': instance.availableTime,
      'estimatedDuration': instance.estimatedDuration,
      'materials': instance.materials,
      'description': instance.description,
      'status': instance.status,
      'auto_expire_at': instance.autoExpireAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'serviceType': instance.serviceType,
    };
