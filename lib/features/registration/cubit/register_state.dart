// lib/features/auth/registration/cubit/register_state.dart
import 'package:equatable/equatable.dart';

enum UserType { homeowner, serviceProvider }
enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final RegisterStatus status;
  final UserType? userType;
  final int serviceProviderStep;
  final String? error;
  final Map<String, dynamic>? data;

  // --- بيانات المستخدم ---
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String region;
  final String companyName;

  // --- بيانات مقدم الخدمة ---
  final List<String> serviceCategories;
  final List<String> serviceRegions;
  final String employeeCount;
  final String bio;
  final List<String> availability;
  final String yearsInBusiness;

  // --- الحقول الإضافية ---
  final String payment;
  final bool active;

  // --- بيانات مساعدة للواجهة ---
  final List<String> availableRegions;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.userType,
    this.serviceProviderStep = 1,
    this.error,
    this.data,
    this.email = '',
    this.password = '',
    this.firstName = '',
    this.lastName = '',
    this.phone = '',
    this.city = '',
    this.region = '',
    this.companyName = '',
    this.serviceCategories = const [],
    this.serviceRegions = const [],
    this.employeeCount = '',
    this.bio = '',
    this.availability = const [],
    this.yearsInBusiness = '',
    this.payment = '0.00',
    this.active = true,
    this.availableRegions = const [],
  });

  RegisterState copyWith({
    RegisterStatus? status,
    UserType? userType,
    int? serviceProviderStep,
    String? error,
    Map<String, dynamic>? data,
    String? email,
    String? password,
    String? firstName,
    String? lastName,
    String? phone,
    String? city,
    String? region,
    String? companyName,
    List<String>? serviceCategories,
    List<String>? serviceRegions,
    String? employeeCount,
    String? bio,
    List<String>? availability,
    String? yearsInBusiness,
    String? payment,
    bool? active,
    List<String>? availableRegions,
  }) {
    return RegisterState(
      status: status ?? this.status,
      userType: userType ?? this.userType,
      serviceProviderStep: serviceProviderStep ?? this.serviceProviderStep,
      error: error ?? this.error,
      data: data ?? this.data,
      email: email ?? this.email,
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      region: region ?? this.region,
      companyName: companyName ?? this.companyName,
      serviceCategories: serviceCategories ?? this.serviceCategories,
      serviceRegions: serviceRegions ?? this.serviceRegions,
      employeeCount: employeeCount ?? this.employeeCount,
      bio: bio ?? this.bio,
      availability: availability ?? this.availability,
      yearsInBusiness: yearsInBusiness ?? this.yearsInBusiness,
      payment: payment ?? this.payment,
      active: active ?? this.active,
      availableRegions: availableRegions ?? this.availableRegions,
    );
  }

  @override
  List<Object?> get props => [
    status,
    userType,
    serviceProviderStep,
    error,
    data,
    email,
    password,
    firstName,
    lastName,
    phone,
    city,
    region,
    companyName,
    serviceCategories,
    serviceRegions,
    employeeCount,
    bio,
    availability,
    yearsInBusiness,
    payment,
    active,
    availableRegions,
  ];
}