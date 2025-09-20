// lib/features/account_settings/domain/repositories/account_settings_repository.dart
import 'package:homecare/features/account_settings/domain/entities/user_profile_entity.dart';

abstract class AccountSettingsRepository {
  Future<UserProfileEntity> getUserProfile(int userId);
  Future<void> updateUserProfile({
    required int userId,
    required String firstName,
    required String lastName,
    required String phone,
    required String city,
    required String region,
  });
  Future<void> changePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  });
  Future<void> deleteAccount(int userId);
}