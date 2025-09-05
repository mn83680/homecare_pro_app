// lib/features/auth/domain/repositories/auth_repository_impl.dart
import '../../data/models/register/RegisterServiceProviderModel.dart';
import '../../data/models/register/register_request_model.dart';
import 'auth_repository.dart';
import '../../data/remote/auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi authApi;

  AuthRepositoryImpl(this.authApi);

  @override
  Future<Map<String, dynamic>> registerHomeowner(RegisterRequestModel model) async {
    return await authApi.registerHomeowner(model.toJson()); // ✅ أضف .toJson()
  }

  @override
  Future<Map<String, dynamic>> registerProvider(RegisterServiceProviderModel model) async {
    return await authApi.registerProvider(model.toJson()); // ✅ أضف .toJson()
  }
}