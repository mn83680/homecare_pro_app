// lib/features/auth/data/models/register_request_model.dart
class RegisterRequestModel {
  final String email;
  final String firstName;
  final String lastName;
  final String region;
  final String phone;
  final String city;
  final String password;

  RegisterRequestModel({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.region,
    required this.phone,
    required this.city,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'region': region,
    'phone': phone,
    'city': city,
    'password': password,
  };
}