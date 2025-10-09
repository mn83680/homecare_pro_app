// lib/core/api_client.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

/// ✅ مخصص للخدمات الأخرى (Services / Tasks)
class ApiClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(

        //baseUrl: "http://192.168.10.69:9000/api/",
        baseUrl: "http://192.168.1.114:9000/api/",
        //baseUrl: "http://192.168.0.168:9000/api/",
        //baseUrl: "http://10.246.101.8:9000/api/", // أو البورت المناسب إذا كان لديك خادم ثاني
        //baseUrl: "http://192.168.108.1:9000/api/",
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