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

    // ✅ بما أن الـ user_id غير موجود في الرد، سنقوم بالبحث عنه يدويًا
    // لذلك لا نتحقق من وجوده هنا
    if (token == null) {
      throw Exception("❌ الرد من السيرفر لا يحتوي على token صالح.");
    }

    await storage.saveToken(token.toString(), refresh.toString());

    // ✅ الخطوة الإضافية: جلب قائمة بجميع المستخدمين
    final allUsers = await remoteDataSource.fetchUsersList();

    // ✅ البحث عن المستخدم المطابق للايميل
    final userMap = allUsers.firstWhere(
          (user) => user['email'] == email,
      orElse: () => throw Exception("❌ لم يتم العثور على المستخدم في قائمة المستخدمين."),
    );

    final userId = userMap['id'];

    await storage.saveUserId(userId.toString());

    // ✅ جلب بيانات المستخدم باستخدام الـ user_id
    final userData = await remoteDataSource.fetchUser(userId);

    final userWithToken = UserEntity.fromMap(userData, token.toString());

    return userWithToken;
  }

  @override
  Future<UserEntity> fetchUser() async {
    final userId = await storage.getUserId();
    final token = await storage.getToken();

    if (userId == null || token == null) {
      throw Exception("User ID or Token not found.");
    }

    final userData = await remoteDataSource.fetchUser(int.parse(userId));

    return UserEntity.fromMap(userData, token);
  }
}