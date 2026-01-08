// lib/core/api_client_v2.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

/// ✅ مخصص للخدمات التي تستخدم البورت 9500
class NotificationClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        // تم تعديل البورت هنا إلى 9500
        //baseUrl: "http://192.168.10.69:9500/api/",
        baseUrl: "http://192.168.137.1:9500/api/",
        //baseUrl: "http://192.168.1.3:9500/api/",
        // baseUrl: "http://192.168.0.168:9500/api/",
        // baseUrl: "http://10.246.101.8:9500/api/",
        // baseUrl: "http://192.168.108.1:9500/api/",

        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    final storage = LocalStorageService();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Token $token';
          }

          // Debug
          debugPrint("🟠 Sending V2 request to: ${options.uri}");
          debugPrint("🟠 Headers: ${options.headers}");

          return handler.next(options);
        },
        onError: (e, handler) {
          debugPrint("❌ V2 Dio Error: ${e.message}");
          return handler.next(e);
        },
      ),
    );

    return dio;
  }
}