part of 'register_cubit.dart';

enum UserType { homeowner, serviceProvider }

class RegisterState extends Equatable {
  final UserType userType;
  final int serviceProviderStep;

  const RegisterState({
    this.userType = UserType.serviceProvider, // غيرته ليبدأ بمقدم الخدمة كما في الصور
    this.serviceProviderStep = 1,
  });

  RegisterState copyWith({
    UserType? userType,
    int? serviceProviderStep,
  }) {
    return RegisterState(
      userType: userType ?? this.userType,
      serviceProviderStep: serviceProviderStep ?? this.serviceProviderStep,
    );
  }

  @override
  List<Object> get props => [userType, serviceProviderStep];
}