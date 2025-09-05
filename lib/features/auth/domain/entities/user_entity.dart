// lib/features/auth/domain/entities/user_entity.dart
class UserEntity {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String role;

  UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
  });

  factory UserEntity.fromMap(Map<String, dynamic> map) {
    return UserEntity(
      id: map['id'],
      email: map['email'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      role: map['role'],
    );
  }
}