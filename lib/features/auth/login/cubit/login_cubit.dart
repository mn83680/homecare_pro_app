// lib/features/auth/login/cubit/login_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';
import '../../data/remote/auth_api.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthApi authApi;

  LoginCubit(this.authApi) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final data = {'email': email, 'password': password};
      final result = await authApi.login(data);
      emit(LoginSuccess(result));
    } on Exception catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}