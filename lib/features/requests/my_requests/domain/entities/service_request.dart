// lib/features/my_requests/domain/entities/service_request.dart

import 'package:equatable/equatable.dart';

class ServiceRequest extends Equatable {
  final int id;
  final String serviceType;
  final String? city;
  final String? region;
  final String status;
  final String scheduleType;
  final List<String> flexibleScheduleDays;
  final DateTime createdAt;

  const ServiceRequest({
    required this.id,
    required this.serviceType,
    this.city,
    this.region,
    required this.status,
    required this.scheduleType,
    required this.flexibleScheduleDays,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, serviceType, city, region, status, scheduleType, flexibleScheduleDays, createdAt];
}