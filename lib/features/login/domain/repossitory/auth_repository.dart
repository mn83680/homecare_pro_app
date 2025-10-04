// lib/features/login/domain/repossitory/auth_repository.dart

import 'package:homecare/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  // تعريف دالة جديدة لجلب بيانات المستخدم
  Future<UserEntity> fetchUser();
  // ✅ إضافة دالة لتسجيل الخروج ومسح بيانات التخزين
  Future<void> logout();
}
