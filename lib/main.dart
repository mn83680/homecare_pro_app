import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/core/ApiClient.dart';
import 'package:homecare/core/auth_client.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/account_settings/cubit/account_settings_cubit.dart';
import 'package:homecare/features/account_settings/data/data_sources/account_settings_remote_data_source.dart';
import 'package:homecare/features/account_settings/data/repositories/account_settings_repository_impl.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';
import 'package:homecare/features/login/data/DataSource/auth_remote_data_source.dart';
import 'package:homecare/features/login/data/repository_imp/auth_repository_impl.dart';
import 'package:homecare/features/login/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/pages/auth_gate.dart';
import 'features/login/cubit/login_cubit.dart';
// ✅ استيراد ملفات Cubit وتفاصيل الطلب الجديدة
import 'package:homecare/features/requests/Details_requests/data/datasources/service_request_details_remote_data_source.dart';
import 'features/requests/Details_requests/cubit/RequestDetailsCubit.dart';
import 'features/requests/Details_requests/data/repositories/ServiceRequestDetailsRepositoryImpl.dart';
import 'features/requests/Details_requests/domain/usecase/get_service_request_details.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // إعداد التبعيات (Dependency Injection)
  final authDio = AuthClient.create();
  final localStorageService = LocalStorageService();
  final authRemoteDataSource = AuthRemoteDataSource(authDio);
  final authRepository = AuthRepositoryImpl(authRemoteDataSource, storage: localStorageService);
  final loginUseCase = LoginUseCase(authRepository);
  final authCubit = AuthCubit(authRepository, localStorageService);

  // إعداد تبعيات AccountSettingsCubit
  final accountSettingsRemoteDataSource = AccountSettingsRemoteDataSource(authDio);
  final accountSettingsRepository = AccountSettingsRepositoryImpl(accountSettingsRemoteDataSource);

  // ✅ إعداد تبعيات Cubit تفاصيل الطلب
  final detailsRemoteDataSource = ServiceRequestDetailsRemoteDataSourceImpl();
  final detailsRepository = ServiceRequestDetailsRepositoryImpl(remoteDataSource: detailsRemoteDataSource);
  final getDetailsUseCase = GetServiceRequestDetails(detailsRepository);

  // تحقق من حالة المصادقة قبل تشغيل التطبيق
  await authCubit.checkAuthentication();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
          create: (context) => LoginCubit(loginUseCase),
        ),
        BlocProvider<AuthCubit>(
          create: (context) => authCubit,
        ),
        BlocProvider<AccountSettingsCubit>(
          create: (context) => AccountSettingsCubit(
            accountSettingsRepository,
            localStorageService,
            context.read<AuthCubit>(),
          ),
        ),
        // ✅ إضافة Cubit تفاصيل الطلب إلى قائمة الـ Providers
        BlocProvider<RequestDetailsCubit>(
          create: (context) => RequestDetailsCubit(getServiceRequestDetails: getDetailsUseCase),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black, // خلفية سوداء
        statusBarIconBrightness: Brightness.light, // الأيقونات بيضاء
      ),
      child: MaterialApp(
        title: 'HomeCare Pro',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C75FF)),
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
          appBarTheme: const AppBarTheme(
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.black,
              statusBarIconBrightness: Brightness.light,
            ),
          ),
        ),
        home: const AuthGate(),
      ),
    );
  }
}