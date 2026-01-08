import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'local_storage_service.dart';

/// Client خاص بسيرفر Rating & Reviews (port 9600)
class RatingApiClient {
  RatingApiClient._();

  static Dio create({LocalStorageService? localStorageService}) {
    final storage = localStorageService ?? LocalStorageService();

    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://192.168.137.1:9600/api',
        connectTimeout: const Duration(seconds: 25),
        receiveTimeout: const Duration(seconds: 25),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            // ✅ توكن من LocalStorage
            final token = await storage.getToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }

            // ✅ X-User-Id لعمليات admin
            if (options.path.contains('/admin_delete/') ||
                options.path.contains('/hide/')) {
              final userId = await storage.getUserId();
              if (userId != null && userId.isNotEmpty) {
                options.headers['X-User-Id'] = userId;
              }
            }
          } catch (e) {
            debugPrint('⚠️ RatingApiClient LocalStorage error: $e');
          }

          debugPrint('🟡 [RatingApi] ${options.method} => ${options.uri}');
          return handler.next(options);
        },
        onError: (e, handler) {
          debugPrint('❌ [RatingApi] Dio error: ${e.message}');
          return handler.next(e);
        },
      ),
    );

    return dio;
  }
}
