import 'package:json_annotation/json_annotation.dart';

part 'service_request_attachment.g.dart';

@JsonSerializable()
class ServiceRequestAttachment {
  final int? id;
  final String? image; // سيكون رابطًا (URL)
  final DateTime? uploadedAt;

  ServiceRequestAttachment({
    this.id,
    this.image,
    this.uploadedAt,
  });

  factory ServiceRequestAttachment.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestAttachmentFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceRequestAttachmentToJson(this);
}