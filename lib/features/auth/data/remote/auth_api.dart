// lib/features/auth/data/remote/auth_api.dart
import 'auth_client.dart';

class AuthApi {
  final AuthClient authClient;

  AuthApi(this.authClient);

  // تسجيل الدخول
  Future<Map<String, dynamic>> login(Map<String, dynamic> data) async {
    final response = await authClient.dioConsumer.post('/login', data: data);
    return response.data;
  }

  // تسجيل مالك منزل
  Future<Map<String, dynamic>> registerHomeowner(Map<String, dynamic> data) async {
    final response = await authClient.dioConsumer.post('/register/homeowner', data: data);
    return response.data;
  }

  // تسجيل مزود خدمة
  Future<Map<String, dynamic>> registerProvider(Map<String, dynamic> data) async {
    final response = await authClient.dioConsumer.post('/register/provider', data: data);
    return response.data;
  }
}