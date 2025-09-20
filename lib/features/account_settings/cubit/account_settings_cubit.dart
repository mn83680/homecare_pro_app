import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import '../../../core/utils/cities_and_regions.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';

import '../domain/repositories/account_settings_repository.dart';
import '../domain/entities/user_profile_entity.dart';
import 'account_settings_state.dart';


class AccountSettingsCubit extends Cubit<AccountSettingsState> {
  final AccountSettingsRepository repository;
  final LocalStorageService storageService;
  final AuthCubit authCubit;

  AccountSettingsCubit(this.repository, this.storageService, this.authCubit)
      : super(AccountSettingsInitial());

  Future<void> loadUserProfile() async {
    emit(AccountSettingsLoading());
    try {
      final userId = await storageService.getUserId();
      if (userId == null) {
        emit(AccountSettingsError('User ID not found.'));
        return;
      }
      final userProfile = await repository.getUserProfile(int.parse(userId));

      final regionsForCity = CityRegionData.getRegionsForCity(userProfile.city);
      emit(AccountSettingsLoaded(
        userProfile: userProfile,
        city: userProfile.city,
        region: userProfile.region,
        regions: regionsForCity,
      ));
    } catch (e) {
      emit(AccountSettingsError('Failed to load user profile.'));
    }
  }

  void onCityChanged(String? city) {
    if (state is AccountSettingsLoaded) {
      final currentState = state as AccountSettingsLoaded;
      final newRegions = CityRegionData.getRegionsForCity(city ?? '');
      emit(currentState.copyWith(
        city: city,
        regions: newRegions,
        resetRegion: true,
      ));
    }
  }

  void onRegionChanged(String? region) {
    if (state is AccountSettingsLoaded) {
      final currentState = state as AccountSettingsLoaded;
      emit(currentState.copyWith(region: region));
    }
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    if (state is! AccountSettingsLoaded) return;
    final currentState = state as AccountSettingsLoaded;

    if (currentState.city == null || currentState.city!.isEmpty || currentState.region == null || currentState.region!.isEmpty) {
      // يمكنك إصدار حالة خطأ هنا لإعلام المستخدم
      return;
    }

    try {
      final userId = await storageService.getUserId();
      if (userId == null) {
        return;
      }
      await repository.updateUserProfile(
        userId: int.parse(userId),
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        city: currentState.city!,
        region: currentState.region!,
      );
      await loadUserProfile();
    } catch (e) {
      // يمكن إصدار حالة خطأ هنا
    }
  }

  Future<void> deleteAccount() async {
    try {
      final userId = await storageService.getUserId();
      if (userId == null) {
        return;
      }
      await repository.deleteAccount(int.parse(userId));
      await authCubit.unauthenticate();
    } catch (e) {
      // يمكن إصدار حالة خطأ هنا
    }
  }
}