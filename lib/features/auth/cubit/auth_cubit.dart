// lib/features/auth/cubit/auth_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/user_entity.dart';


abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthUnauthenticated extends AuthState {} // حالة الزائر (غير مسجل دخول)

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  AuthAuthenticated(this.user);
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // دالة تُستدعى عند نجاح تسجيل الدخول
  void authenticate(UserEntity user) {
    emit(AuthAuthenticated(user));
  }

  // دالة تُستدعى عند تسجيل الخروج
  void unauthenticate() {
    emit(AuthUnauthenticated());
  }

  // يمكنك إضافة دالة للتحقق من وجود Token
  Future<void> checkAuthentication() async {
    // هنا تقوم بالتحقق من LocalStorage
    // إذا وجدت Token، قم باسترجاع بيانات المستخدم وأصدر حالة AuthAuthenticated
    // إذا لم تجد، قم بإصدار حالة AuthUnauthenticated
    emit(AuthUnauthenticated()); // مثال افتراضي
  }
}