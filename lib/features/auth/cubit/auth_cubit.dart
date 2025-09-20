import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/auth/domain/entities/user_entity.dart';
import 'package:homecare/features/login/domain/repossitory/auth_repository.dart';


abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthUnauthenticated extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  AuthAuthenticated(this.user);
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  final LocalStorageService storage;

  AuthCubit(this.authRepository, this.storage) : super(AuthInitial());

  // ✅ دالة التحقق من المصادقة
  Future<void> checkAuthentication() async {
    final token = await storage.getToken();
    final userId = await storage.getUserId();

    if (token != null && userId != null) {
      try {
        final user = await authRepository.fetchUser();
        emit(AuthAuthenticated(user));
      } catch (e) {
        // إذا فشل جلب بيانات المستخدم، امسح التوكن وسجل الخروج
        await storage.deleteToken();
        emit(AuthUnauthenticated());
      }
    } else {
      emit(AuthUnauthenticated());
    }
  }

  // ✅ دالة تُستدعى عند نجاح تسجيل الدخول
  void authenticate(UserEntity user) {
    emit(AuthAuthenticated(user));
  }

  // ✅ دالة تُستدعى عند تسجيل الخروج
  Future<void> unauthenticate() async {
    await storage.deleteToken();
    emit(AuthUnauthenticated());
  }
}