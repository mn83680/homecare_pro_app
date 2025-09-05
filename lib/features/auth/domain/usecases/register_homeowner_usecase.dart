// lib/features/auth/domain/usecases/register_homeowner_usecase.dart
import 'package:flutter/foundation.dart';

import '../../data/models/register/register_request_model.dart';
import '../repositories/auth_repository.dart';

class RegisterHomeownerUseCase {
  final AuthRepository repository;

  RegisterHomeownerUseCase(this.repository);

  Future<Map<String, dynamic>> execute(RegisterRequestModel model) async {
    return await repository.registerHomeowner(model);
  }
}