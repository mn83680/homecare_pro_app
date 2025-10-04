// lib/features/auth/registration/cubit/register_cubit.dart
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/cities_and_regions.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final Dio _dioClient;

  // ✅ تم تبسيط الكونستركتور
  RegisterCubit(this._dioClient) : super(const RegisterState());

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
      // ✅ Payload مطابق لـ API Definition
      final data = {
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'region': region,
        'phone': phone,
        'city': city,
        'password': password,
      };

      // ✅ استخدام Endpoint الصحيح لتسجيل مالك المنزل
      final response = await _dioClient.post('/auth/register/homeowner', data: data);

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

// تم حذف جميع الدوال المتعلقة بمقدم الخدمة
}