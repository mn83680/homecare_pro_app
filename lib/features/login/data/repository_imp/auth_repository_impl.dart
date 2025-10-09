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

    // التحقق من التوكن (قد يكون 'access' أو 'access_token' أو 'token')
    final token = result['access'] ?? result['access_token'] ?? result['token'];
    final refresh = result['refresh'] ?? result['refresh_token'] ?? '';

    if (token == null) {
      throw Exception("❌ الرد من السيرفر لا يحتوي على token صالح.");
    }

    await storage.saveToken(token.toString(), refresh.toString());

    // جلب قائمة بجميع المستخدمين (للحصول على الـ ID والدور)
    final allUsers = await remoteDataSource.fetchUsersList();

    // 💡 التعديل: تحويل البريد الإلكتروني للمقارنة إلى أحرف صغيرة وإزالة المسافات
    final lowerCaseEmail = email.toLowerCase().trim();

    // ✅ البحث عن المستخدم المطابق للايميل - معالجة حساسية حالة الأحرف
    final userMap = allUsers.firstWhere(
      // التأكد من أن user['email'] موجود قبل محاولة .toLowerCase()
          (user) => user['email']?.toString().toLowerCase().trim() == lowerCaseEmail,
      orElse: () => throw Exception("❌ لم يتم العثور على المستخدم المطابق لـ ($email) في قائمة المستخدمين. تأكد من إدخال البريد بشكل صحيح."),
    );

    final userId = userMap['id'];
    final userRole = userMap['role'];

    await storage.saveUserId(userId.toString());
    await storage.saveUserRole(userRole.toString());

    // ✅ جلب بيانات المستخدم باستخدام الـ user_id - سيتم تنفيذ هذا النداء الآن
    final userData = await remoteDataSource.fetchUser(userId);

    final userWithToken = UserEntity.fromMap(userData, token.toString());

    return userWithToken;
  }

// ✅ تنفيذ دالة جلب التوكن (لحل مشكلة البناء السابقة)
  @override
  Future<String?> getToken() async {
    return await storage.getToken();
  }

  @override
  Future<UserEntity> fetchUser() async {
    final userId = await storage.getUserId();
    final token = await storage.getToken();

    if (userId != null && token != null) {
      final userData = await remoteDataSource.fetchUser(int.parse(userId));
      return UserEntity.fromMap(userData, token);
    }
    throw Exception("لا يوجد بيانات مستخدم محفوظة لتسجيل الدخول التلقائي.");
  }

  @override
  Future<void> logout() async {
    await storage.clearAll();
  }
}