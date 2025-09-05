// part of 'login_cubit.dart';
//
// // الفئة الأساسية المجردة لجميع الحالات
// abstract class LoginState extends Equatable {
//   const LoginState();
//
//   @override
//   List<Object> get props => [];
// }
//
// // الحالة الأولية عند فتح الصفحة
// class LoginInitial extends LoginState {}
//
// // حالة الانتظار بعد الضغط على زر الدخول
// class LoginLoading extends LoginState {}
//
// // حالة نجاح تسجيل الدخول
// class LoginSuccess extends LoginState {}
//
// // حالة فشل تسجيل الدخول مع رسالة خطأ
// class LoginFailure extends LoginState {
//   final String error;
//
//   const LoginFailure({required this.error});
//
//   @override
//   List<Object> get props => [error];
// }
// lib/features/auth/login/cubit/login_state.dart
import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final Map<String, dynamic> data;
  LoginSuccess(this.data);

  @override
  List<Object> get props => [data];
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure(this.error);

  @override
  List<Object> get props => [error];
}