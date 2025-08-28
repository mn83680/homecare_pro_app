part of 'login_cubit.dart';

// الفئة الأساسية المجردة لجميع الحالات
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

// الحالة الأولية عند فتح الصفحة
class LoginInitial extends LoginState {}

// حالة الانتظار بعد الضغط على زر الدخول
class LoginLoading extends LoginState {}

// حالة نجاح تسجيل الدخول
class LoginSuccess extends LoginState {}

// حالة فشل تسجيل الدخول مع رسالة خطأ
class LoginFailure extends LoginState {
  final String error;

  const LoginFailure({required this.error});

  @override
  List<Object> get props => [error];
}