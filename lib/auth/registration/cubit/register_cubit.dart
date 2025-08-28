import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState());

  void setUserType(UserType userType) {
    emit(state.copyWith(userType: userType, serviceProviderStep: 1));
  }

  void nextStep() {
    if (state.serviceProviderStep < 4) {
      emit(state.copyWith(serviceProviderStep: state.serviceProviderStep + 1));
    }
  }

  void previousStep() {
    if (state.serviceProviderStep > 1) {
      emit(state.copyWith(serviceProviderStep: state.serviceProviderStep - 1));
    }
  }
}