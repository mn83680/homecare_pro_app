import 'package:homecare/features/account_settings/data/data_sources/account_settings_remote_data_source.dart';
import 'package:homecare/features/account_settings/domain/entities/user_profile_entity.dart';
import 'package:homecare/features/account_settings/domain/repositories/account_settings_repository.dart';

// ✅ هذا الملف مسؤول عن الربط بين مصدر البيانات (DataSource) وطبقة المنطق (Domain)
class AccountSettingsRepositoryImpl implements AccountSettingsRepository {
  final AccountSettingsRemoteDataSource remoteDataSource;

  AccountSettingsRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserProfileEntity> getUserProfile(int userId) async {
    // ✅ هنا نقوم باستدعاء الدالة التي تجلب البيانات
    final userProfile = await remoteDataSource.getUserProfile(userId);
    // ✅ ثم نقوم بإرجاع الكائن مباشرةً دون الحاجة لإعادة إنشائه
    return userProfile;
  }

  @override
  Future<void> updateUserProfile({
    required int userId,
    required String firstName,
    required String lastName,
    required String phone,
    required String city,
    required String region,
  }) async {
    await remoteDataSource.updateUserProfile(
      userId: userId,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      city: city,
      region: region,
    );
  }

  @override
  Future<void> changePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  }) async {
    await remoteDataSource.changePassword(
      userId: userId,
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
  }

  @override
  Future<void> deleteAccount(int userId) async {
    await remoteDataSource.deleteAccount(userId);
  }
}
