// lib/features/auth/domain/repositories/auth_repository.dart

import '../../data/models/register/RegisterServiceProviderModel.dart';
import '../../data/models/register/register_request_model.dart';

abstract class AuthRepository {
  Future<Map<String, dynamic>> registerHomeowner(RegisterRequestModel model);
  Future<Map<String, dynamic>> registerProvider(RegisterServiceProviderModel model);
}