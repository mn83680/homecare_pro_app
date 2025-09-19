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
      context.read<AuthCubit>().authenticate(user);
      emit(LoginSuccess(user.token));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}