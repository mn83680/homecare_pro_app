import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  // دالة تسجيل الدخول
  Future<void> login(String email, String password) async {
    // 1. إصدار حالة التحميل (Loading)
    emit(LoginLoading());

    // 2. محاكاة انتظار لمدة ثانيتين
    await Future.delayed(const Duration(seconds: 2));

    // 3. التحقق من اسم المستخدم وكلمة المرور
    if (email.trim() == 'admin' && password == '1234') {
      // في حالة النجاح، نصدر حالة النجاح
      emit(LoginSuccess());

    } else {
      // في حالة الفشل، نصدر حالة الفشل مع رسالة خطأ
      emit(const LoginFailure(error: 'اسم المستخدم أو كلمة المرور غير صحيحة'));
    }
  }
}