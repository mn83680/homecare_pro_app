// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_request_attachment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServiceRequestAttachment _$ServiceRequestAttachmentFromJson(
  Map<String, dynamic> json,
) => ServiceRequestAttachment(
  id: (json['id'] as num?)?.toInt(),
  image: json['image'] as String?,
  uploadedAt: json['uploadedAt'] == null
      ? null
      : DateTime.parse(json['uploadedAt'] as String),
);

Map<String, dynamic> _$ServiceRequestAttachmentToJson(
  ServiceRequestAttachment instance,
) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'uploadedAt': instance.uploadedAt?.toIso8601String(),
};
