// lib/features/login/presentation/cubit/login_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';
import 'package:homecare/features/login/domain/usecases/login_usecase.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginInitial());

  Future<void> login(BuildContext context, String email, String password) async {
    emit(LoginLoading());
    try {
      final user = await loginUseCase.execute(email, password);

      // ✅ التحقق الجديد: إذا كان الدور ليس 'customer'
      if (user.role != 'customer' && user.role != 'homeowner') { // نفترض أن الأدوار المقبولة هي customer/homeowner
        // ⚠️ يجب التأكد من أن حقل role موجود في UserEntity

        // تسجيل الخروج فوراً وحذف البيانات إذا لم يكن الدور المطلوب
        await loginUseCase.repository.logout();

        emit(LoginFailure(
            'حسابك هو حساب ${user.role} وليس حساب مستخدم (customer/homeowner). يرجى استخدام التطبيق المناسب.'
        ));
        return;
      }

      context.read<AuthCubit>().authenticate(user);
      emit(LoginSuccess(user.token));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
