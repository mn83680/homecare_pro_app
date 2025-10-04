// lib/features/login/domain/usecases/login_usecase.dart
import '../../../auth/domain/entities/user_entity.dart';
import '../repossitory/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> execute(String email, String password) async {
    return await repository.login(email, password);
  }

  // ✅ دالة جديدة لتسجيل الخروج تستدعي دالة الـ Repository
  Future<void> logout() async {
    return await repository.logout();
  }
}
