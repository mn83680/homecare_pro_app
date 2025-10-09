// lib/features/login/cubit/login_cubit.dart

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

      // 🟢 التحقق من دور المستخدم (يجب أن يكون 'customer' لهذا التطبيق)
      if (user.role != 'customer') {
        await loginUseCase.logout();
        emit(LoginFailure(
            'هذا الحساب من نوع (${user.role}) وليس حساب عميل (customer). يرجى استخدام التطبيق المخصص لحسابك.'
        ));
        return;
      }

      // ✅ الحصول على التوكن باستخدام الدالة الجديدة
      final token = await loginUseCase.repository.getToken(); // ⬅️ تم التعديل هنا
      if (token != null) {
        emit(LoginSuccess(token));

        // 💡 استدعاء الدالة (يفترض وجودها الآن في AuthCubit)
        // ملاحظة: تأكد من تعريف `loggedIn(UserEntity user)` في AuthCubit
        BlocProvider.of<AuthCubit>(context).loggedIn(user);
      } else {
        emit(LoginFailure('فشل في جلب رمز التوكن بعد تسجيل الدخول.'));
      }

    } on Exception catch (e) {
      emit(LoginFailure(e.toString()));
    } catch (e) {
      emit(LoginFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }
}