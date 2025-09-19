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
    final response = await dio.get(
      "/users/me/$userId/",
    );

    if (response.statusCode == 200 && response.data != null) {
      return Map<String, dynamic>.from(response.data);
    } else {
      throw Exception("فشل جلب بيانات المستخدم: ${response.statusCode}");
    }
  }

  // ✅ دالة جديدة لجلب قائمة بجميع المستخدمين
  Future<List<dynamic>> fetchUsersList() async {
    final response = await dio.get(
      "/users/users/",
    );

    if (response.statusCode == 200 && response.data != null) {
      return response.data['results']; // قد يختلف المفتاح حسب الرد
    } else {
      throw Exception("فشل جلب قائمة المستخدمين: ${response.statusCode}");
    }
  }
}