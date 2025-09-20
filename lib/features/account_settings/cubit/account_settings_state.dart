import 'package:equatable/equatable.dart';
import 'package:homecare/features/account_settings/domain/entities/user_profile_entity.dart';

// ✅ جعل الكلاس الأساسي يمتد من Equatable
abstract class AccountSettingsState extends Equatable {
  const AccountSettingsState();

  @override
  List<Object?> get props => [];
}

class AccountSettingsInitial extends AccountSettingsState {}

class AccountSettingsLoading extends AccountSettingsState {}

// ✅ تعديل الحالة AccountSettingsLoaded بشكل كامل
class AccountSettingsLoaded extends AccountSettingsState {
  final UserProfileEntity userProfile;
  final String? city; // المدينة المختارة حالياً في القائمة
  final String? region; // المنطقة المختارة حالياً في القائمة
  final List<String> regions; // قائمة المناطق المتاحة للمدينة المختارة

  const AccountSettingsLoaded({
    required this.userProfile,
    this.city,
    this.region,
    this.regions = const [],
  });

  // دالة مساعدة لنسخ الحالة مع تحديث بعض القيم بسهولة
  AccountSettingsLoaded copyWith({
    UserProfileEntity? userProfile,
    String? city,
    String? region,
    List<String>? regions,
    bool resetRegion = false, // لتفريغ حقل المنطقة عند تغيير المدينة
  }) {
    return AccountSettingsLoaded(
      userProfile: userProfile ?? this.userProfile,
      city: city ?? this.city,
      region: resetRegion ? null : (region ?? this.region),
      regions: regions ?? this.regions,
    );
  }

  @override
  List<Object?> get props => [userProfile, city, region, regions];
}

class AccountSettingsError extends AccountSettingsState {
  final String message;
  const AccountSettingsError(this.message);

  @override
  List<Object?> get props => [message];
}