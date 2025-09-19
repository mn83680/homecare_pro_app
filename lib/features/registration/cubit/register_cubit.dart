// lib/features/auth/registration/cubit/register_cubit.dart
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/cities_and_regions.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  // إضافة Dio كعميل مباشر
  final Dio _dioClient;

  // استقبل Dio في constructor
  RegisterCubit(this._dioClient) : super(const RegisterState(userType: UserType.homeowner));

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
      final data = {
        'email': email,
        'first_name': firstName,
        'last_name': lastName,
        'region': region,
        'phone': phone,
        'city': city,
        'password': password,
        'role': 'homeowner' // تحديد نوع المستخدم
      };

      // إرسال طلب HTTP مباشرة باستخدام Dio
      final response = await _dioClient.post('/register', data: data);

      emit(state.copyWith(status: RegisterStatus.success, data: response.data));
    } on DioException catch (e) {
      String errorMessage = e.response?.data['detail'] ?? 'فشل في تسجيل المالك. الرجاء المحاولة مرة أخرى.';
      emit(state.copyWith(status: RegisterStatus.failure, error: errorMessage));
    } catch (e) {
      emit(state.copyWith(
        status: RegisterStatus.failure,
        error: 'An unknown error occurred: ${e.toString()}',
      ));
    }
  }

  Future<void> submitProviderRegistration() async {
    emit(state.copyWith(status: RegisterStatus.loading));
    try {
      final data = {
        'email': state.email,
        'password': state.password,
        'first_name': state.firstName,
        'last_name': state.lastName,
        'phone': state.phone,
        'city': state.city,
        'region': state.region,
        'company_name': state.companyName,
        'service_categories': state.serviceCategories,
        'service_regions': state.serviceRegions,
        'employee_count': state.employeeCount,
        'bio': state.bio,
        'availability': state.availability,
        'years_in_business': state.yearsInBusiness,
        'payment': state.payment,
        'active': state.active,
        'role': 'service_provider' // تحديد نوع المستخدم
      };

      // إرسال طلب HTTP مباشرة باستخدام Dio
      final response = await _dioClient.post('/register', data: data);

      emit(state.copyWith(status: RegisterStatus.success, data: response.data));
    } on DioException catch (e) {
      String errorMessage = e.response?.data['detail'] ?? 'فشل في تسجيل المزود. الرجاء المحاولة مرة أخرى.';
      emit(state.copyWith(status: RegisterStatus.failure, error: errorMessage));
    } catch (e) {
      emit(state.copyWith(
        status: RegisterStatus.failure,
        error: 'An unknown error occurred: ${e.toString()}',
      ));
    }
  }
}