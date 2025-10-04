// lib/features/auth/registration/cubit/register_state.dart
import 'package:equatable/equatable.dart';

// تم إزالة UserType enum لأنه لم يعد مطلوباً

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final RegisterStatus status;
  final String? error;
  final Map<String, dynamic>? data;

  // --- بيانات المستخدم الأساسية ---
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String region;

  // --- بيانات مساعدة للواجهة ---
  final List<String> availableRegions;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.error,
    this.data,
    this.email = '',
    this.password = '',
    this.firstName = '',
    this.lastName = '',
    this.phone = '',
    this.city = '',
    this.region = '',
    this.availableRegions = const [],
  });

  RegisterState copyWith({
    RegisterStatus? status,
    String? error,
    Map<String, dynamic>? data,
    String? email,
    String? password,
    String? firstName,
    String? lastName,
    String? phone,
    String? city,
    String? region,
    List<String>? availableRegions,
  }) {
    return RegisterState(
      status: status ?? this.status,
      error: error ?? this.error,
      data: data ?? this.data,
      email: email ?? this.email,
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      region: region ?? this.region,
      availableRegions: availableRegions ?? this.availableRegions,
    );
  }

  @override
  List<Object?> get props => [
    status,
    error,
    data,
    email,
    password,
    firstName,
    lastName,
    phone,
    city,
    region,
    availableRegions,
  ];
}