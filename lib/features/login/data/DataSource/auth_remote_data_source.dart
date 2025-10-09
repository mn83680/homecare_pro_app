// lib/features/login/data/DataSource/auth_remote_data_source.dart

import 'package:dio/dio.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await dio.post(
      "/auth/login",
      data: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200 && response.data != null) {
      return Map<String, dynamic>.from(response.data);
    } else {
      throw Exception("فشل تسجيل الدخول: ${response.statusCode}");
    }
  }

  Future<Map<String, dynamic>> fetchUser(int userId) async {
    // ⚠️ تأكد من أن الـ endpoint يدعم جلب بيانات المستخدم بالـ ID
    final response = await dio.get(
      "/users/me/$userId/",
    );

    if (response.statusCode == 200 && response.data != null) {
      return Map<String, dynamic>.from(response.data);
    } else {
      throw Exception("فشل جلب بيانات المستخدم: ${response.statusCode}");
    }
  }

  // ✅ دالة جديدة لجلب قائمة بجميع المستخدمين للبحث عن الـ ID - تم التعديل لمعالجة الرد المُبوّب
  Future<List<dynamic>> fetchUsersList() async {
    final response = await dio.get(
      "/users/users/",
    );

    if (response.statusCode == 200 && response.data != null) {

      // 💡 التعديل الحاسم: استخراج القائمة من مفتاح 'results' إذا كان موجوداً
      if (response.data is Map && response.data.containsKey('results')) {
        return List<dynamic>.from(response.data['results']);
      }

      // الحالة البديلة: إذا كان الرد عبارة عن قائمة مباشرة
      if (response.data is List) {
        return List<dynamic>.from(response.data);
      }

      // حالة فشل غير متوقعة
      throw Exception("هيكل بيانات قائمة المستخدمين غير متوقع.");

    } else {
      throw Exception("فشل جلب قائمة المستخدمين: ${response.statusCode}");
    }
  }
}