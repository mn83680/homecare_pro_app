// lib/features/auth/registration/cubit/register_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/utils/cities_and_regions.dart';
import '../../data/models/register/RegisterServiceProviderModel.dart';
import '../../data/models/register/register_request_model.dart';
import '../../domain/usecases/register_homeowner_usecase.dart';
import '../../domain/usecases/register_provider_usecase.dart';
import 'register_state.dart';


class RegisterCubit extends Cubit<RegisterState> {
  final RegisterHomeownerUseCase registerHomeownerUseCase;
  final RegisterProviderUseCase registerProviderUseCase;

  RegisterCubit(
      this.registerHomeownerUseCase,
      this.registerProviderUseCase,
      ) : super(const RegisterState(userType: UserType.homeowner));

  void setUserType(UserType userType) {
    emit(state.copyWith(userType: userType));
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

  void setStep1Data({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String companyName,
  }) {
    emit(state.copyWith(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      companyName: companyName,
    ));
  }

  void setStep2Data({
    required String city,
    required String region,
  }) {
    emit(state.copyWith(
      city: city,
      region: region,
    ));
  }

  void setStep3Data({
    required List<String> serviceCategories,
    required List<String> serviceRegions,
    required String employeeCount,
    required String yearsInBusiness,
  }) {
    emit(state.copyWith(
      serviceCategories: serviceCategories,
      serviceRegions: serviceRegions,
      employeeCount: employeeCount,
      yearsInBusiness: yearsInBusiness,
    ));
  }

  void setStep4Data({
    required String bio,
    required List<String> availability,
    String? payment,
    bool? active,
  }) {
    emit(state.copyWith(
      bio: bio,
      availability: availability,
      payment: payment,
      active: active,
    ));
  }

  void onCityChanged(String? city) {
    if (city == null || city.isEmpty) {
      emit(state.copyWith(city: '', region: '', availableRegions: []));
      return;
    }
    final regions = CityRegionData.citiesWithRegions[city] ?? [];
    emit(state.copyWith(city: city, region: '', availableRegions: regions));
  }

  void onRegionChanged(String? region) {
    if (region == null || region.isEmpty) return;
    emit(state.copyWith(region: region));
  }

  Future<void> registerHomeowner({
    required String email,
    required String firstName,
    required String lastName,
    required String phone,
    required String city,
    required String region,
    required String password,
  }) async {
    emit(state.copyWith(status: RegisterStatus.loading));
    try {
      final model = RegisterRequestModel(
        email: email,
        firstName: firstName,
        lastName: lastName,
        region: region,
        phone: phone,
        city: city,
        password: password,
      );
      final result = await registerHomeownerUseCase.execute(model);
      emit(state.copyWith(status: RegisterStatus.success, data: result));
    } on Exception catch (e) {
      emit(state.copyWith(
        status: RegisterStatus.failure,
        error: e.toString(),
      ));
    }
  }

  Future<void> submitProviderRegistration() async {
    emit(state.copyWith(status: RegisterStatus.loading));
    try {
      final model = RegisterServiceProviderModel(
        email: state.email,
        password: state.password,
        firstName: state.firstName,
        lastName: state.lastName,
        phone: state.phone,
        city: state.city,
        region: state.region,
        companyName: state.companyName,
        serviceCategories: state.serviceCategories,
        serviceRegions: state.serviceRegions,
        employeeCount: state.employeeCount,
        bio: state.bio,
        availability: state.availability,
        yearsInBusiness: state.yearsInBusiness,
        payment: state.payment,
        active: state.active,
      );

      final errors = model.validate();
      if (errors.isNotEmpty) {
        emit(state.copyWith(
          status: RegisterStatus.failure,
          error: errors.join('\n'), // Use newline for better display
        ));
        return;
      }

      final result = await registerProviderUseCase.execute(model);
      emit(state.copyWith(status: RegisterStatus.success, data: result));
    } on Exception catch (e) {
      emit(state.copyWith(
        status: RegisterStatus.failure,
        error: e.toString(),
      ));
    }
  }
}