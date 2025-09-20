import 'dart:convert';

class UserProfileEntity {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String region;
  final String role;
  final bool active;
  final String payment;
  final DateTime createdAt;

  UserProfileEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.city,
    required this.region,
    required this.role,
    required this.active,
    required this.payment,
    required this.createdAt,
  });

  // ✅ منشئ المصنع (factory constructor) لتحويل JSON إلى كائن Dart
  factory UserProfileEntity.fromJson(Map<String, dynamic> json) {
    return UserProfileEntity(
      id: json['id'] as int,
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phone: json['phone'] as String,
      city: json['city'] as String,
      region: json['region'] as String,
      role: json['role'] as String,
      active: json['active'] as bool,
      payment: json['payment'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
