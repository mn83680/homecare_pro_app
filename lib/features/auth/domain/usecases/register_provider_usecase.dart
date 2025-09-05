// lib/features/auth/domain/usecases/register_provider_usecase.dart
import 'package:flutter/foundation.dart';
import '../../data/models/register/RegisterServiceProviderModel.dart';
import '../repositories/auth_repository.dart';

class RegisterProviderUseCase {
  final AuthRepository repository;

  RegisterProviderUseCase(this.repository);

  Future<Map<String, dynamic>> execute(RegisterServiceProviderModel model) async {
    return await repository.registerProvider(model);
  }
}