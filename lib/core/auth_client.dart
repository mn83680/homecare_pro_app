// lib/core/auth_client.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

/// ✅ مخصص لتسجيل الدخول فقط
class AuthClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.137.1:8000",
        //baseUrl: "http://192.168.1.3:8000", //school
        //baseUrl: "http://192.168.0.168:8000", //school
        //baseUrl: "http://10.246.101.8:8000", // User Management Service
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),

        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    final storage = LocalStorageService();

    // ✅ إضافة Interceptor لضمان إضافة التوكن لجميع الطلبات بعد تسجيل الدخول
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Token $token';
          }
          debugPrint("🟡 Sending request to: ${options.uri}");
          debugPrint("🟡 Headers: ${options.headers}");
          return handler.next(options);
        },
        onError: (e, handler) {
          debugPrint("❌ Dio Error: ${e.message}");
          return handler.next(e);
        },
      ),
    );

    return dio;
  }
}