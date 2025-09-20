import 'package:dio/dio.dart';
import 'package:homecare/features/account_settings/domain/entities/user_profile_entity.dart';

// ✅ هذا المصدر مسؤول عن التواصل مع الـ API
class AccountSettingsRemoteDataSource {
  final Dio dio;

  AccountSettingsRemoteDataSource(this.dio);

  Future<UserProfileEntity> getUserProfile(int userId) async {
    // ⚠️ المسار الصحيح الذي تم تأكيده
    final response = await dio.get('/users/me/$userId/');
    return UserProfileEntity.fromJson(response.data);
  }

  Future<void> updateUserProfile({
    required int userId,
    required String firstName,
    required String lastName,
    required String phone,
    required String city,
    required String region,
  }) async {
    final data = {
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'city': city,
      'region': region,
    };
    // ⚠️ المسار الصحيح لتحديث البيانات
    await dio.put('/users/account/$userId/update/', data: data);
  }

  Future<void> changePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  }) async {
    final data = {
      'old_password': oldPassword,
      'new_password': newPassword,
    };
    await dio.put('/users/account/$userId/update/password', data: data);
  }

  Future<void> deleteAccount(int userId) async {
    await dio.delete('/users/account/$userId/delete/');
  }
}
