// lib/features/login/domain/repossitory/auth_repository.dart

import 'package:homecare/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> fetchUser();
  Future<void> logout();

  // ✅ إضافة دالة جديدة لجلب التوكن
  Future<String?> getToken(); // 💡 الجديد
}