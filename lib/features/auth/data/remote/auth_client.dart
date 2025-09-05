// lib/features/auth/data/remote/auth_client.dart
import 'package:dio/dio.dart';
import '../../../../core/api/base_urls.dart';
import '../../../../core/api/dio_consumer.dart';

class AuthClient {
  final DioConsumer dioConsumer;

  AuthClient(this.dioConsumer);

  AuthClient.create()
      : dioConsumer = DioConsumer(
    dio: Dio(
      BaseOptions(
        baseUrl: BaseUrls.auth,
        connectTimeout: Duration(seconds: 10),
        receiveTimeout: Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    ),
  );
}