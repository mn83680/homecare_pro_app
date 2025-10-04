// lib/features/login/data/repository_imp/auth_repository_impl.dart

import 'package:flutter/foundation.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/auth/domain/entities/user_entity.dart';
import 'package:homecare/features/login/data/DataSource/auth_remote_data_source.dart';
import 'package:homecare/features/login/domain/repossitory/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final LocalStorageService storage;

  AuthRepositoryImpl(this.remoteDataSource, {LocalStorageService? storage})
      : storage = storage ?? LocalStorageService();

  @override
  Future<UserEntity> login(String email, String password) async {
    final result = await remoteDataSource.login(email, password);

    final token = result['access'] ?? result['access_token'] ?? result['token'];
    final refresh = result['refresh'] ?? result['refresh_token'] ?? '';

    if (token == null) {
      throw Exception("❌ الرد من السيرفر لا يحتوي على token صالح.");
    }

    await storage.saveToken(token.toString(), refresh.toString());

    // ✅ الخطوة الإضافية: جلب قائمة بجميع المستخدمين (للحصول على الـ ID والدور)
    final allUsers = await remoteDataSource.fetchUsersList();

    // ✅ البحث عن المستخدم المطابق للايميل
    final userMap = allUsers.firstWhere(
          (user) => user['email'] == email,
      orElse: () => throw Exception("❌ لم يتم العثور على المستخدم في قائمة المستخدمين."),
    );

    final userId = userMap['id'];
    final userRole = userMap['role']; // 💡 جلب الدور من بيانات المستخدم

    await storage.saveUserId(userId.toString());
    await storage.saveUserRole(userRole.toString()); // ✅ حفظ الدور

    // ✅ جلب بيانات المستخدم باستخدام الـ user_id
    final userData = await remoteDataSource.fetchUser(userId);

    final userWithToken = UserEntity.fromMap(userData, token.toString());

    return userWithToken;
  }

  @override
  Future<UserEntity> fetchUser() async {
    final userId = await storage.getUserId();
    final token = await storage.getToken();

    // 💡 يمكن جلب الدور هنا أيضاً وتخزينه في UserEntity إذا لم يكن موجوداً
    // هذا يضمن أن يكون لديك الدور حتى إذا فشلت عملية login

    // ... (باقي منطق جلب المستخدم)
    if (userId != null && token != null) {
      final userData = await remoteDataSource.fetchUser(int.parse(userId));
      return UserEntity.fromMap(userData, token);
    }
    throw Exception('No saved credentials');
  }

  @override
  Future<void> logout() async {
    await storage.deleteToken();
  }
}
