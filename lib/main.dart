import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/core/ApiClient.dart';
import 'package:homecare/core/auth_client.dart';
import 'package:homecare/core/local_storage_service.dart';

// --- استيراد الإشعارات الجديدة ---
import 'package:homecare/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:homecare/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:homecare/features/notifications/domain/repositories/notification_repository.dart';
import 'package:homecare/features/notifications/domain/usecases/get_notifications.dart'; // 🟢 إضافة استيراد لـ GetNotifications
import 'package:homecare/features/notifications/domain/usecases/get_unread_count.dart';
import 'package:homecare/features/notifications/cubit/notifications_cubit.dart'; // 🟢 إضافة استيراد لـ NotificationsCubit
import 'package:homecare/features/notifications/cubit/unread_count_cubit.dart';
// -----------------------------

// --- استيراد الـ Repositories الأخرى ---
import 'package:homecare/features/account_settings/data/repositories/account_settings_repository_impl.dart';
import 'package:homecare/features/login/data/repository_imp/auth_repository_impl.dart';
import 'package:homecare/features/requests/Details_requests/data/repositories/ServiceRequestDetailsRepositoryImpl.dart';
import 'package:homecare/features/requests/new_request/data/repositories/new_request_repository_impl.dart';
import 'package:homecare/features/requests/requests_with_offers/data/repositories/offers_repository_impl.dart';
import 'package:homecare/features/services_management/data/repositories/services_repository_impl.dart';
import 'package:homecare/features/services_management/domain/repositories/services_repository.dart';

// --- استيراد الـ Data Sources الأخرى ---
import 'package:homecare/features/account_settings/data/data_sources/account_settings_remote_data_source.dart';
import 'package:homecare/features/login/data/DataSource/auth_remote_data_source.dart';
import 'package:homecare/features/requests/Details_requests/data/datasources/service_request_details_remote_data_source.dart';
import 'package:homecare/features/requests/new_request/data/datasources/new_request_remote_data_source.dart';
import 'package:homecare/features/requests/requests_with_offers/data/datasources/offers_remote_data_source.dart';
import 'package:homecare/features/services_management/data/datasources/services_remote_data_source.dart';

// --- استيراد الـ Use Cases الأخرى ---
import 'package:homecare/features/login/domain/usecases/login_usecase.dart';
import 'package:homecare/features/requests/Details_requests/domain/usecase/get_service_request_details.dart';
import 'package:homecare/features/requests/new_request/domain/usecases/create_new_request_usecase.dart';
import 'package:homecare/features/requests/requests_with_offers/domain/usecases/get_offers_for_request.dart';

// --- استيراد الـ Cubits الأخرى ---
import 'package:homecare/features/account_settings/cubit/account_settings_cubit.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';
import 'package:homecare/features/login/cubit/login_cubit.dart';
import 'package:homecare/features/requests/Details_requests/cubit/RequestDetailsCubit.dart';
import 'package:homecare/features/requests/new_request/cubit/new_request_cubit.dart';
import 'package:homecare/features/requests/requests_with_offers/cubit/offers_cubit.dart';

// --- استيراد الواجهات ---
import 'core/NotificationClient.dart';
import 'features/auth/presentation/pages/auth_gate.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localStorageService = LocalStorageService();
  final authDio = AuthClient.create();
  final apiDio = ApiClient.create();
  final apiDioV2 = NotificationClient.create(); // 🟢 عميل البورت 9500

  // --- Data Sources: إضافة إشعارات ---
  final authRemoteDataSource = AuthRemoteDataSource(authDio);
  final accountSettingsRemoteDataSource = AccountSettingsRemoteDataSource(authDio);
  final newRequestRemoteDataSource = NewRequestRemoteDataSourceImpl(dio: apiDio);
  final detailsRemoteDataSource = ServiceRequestDetailsRemoteDataSourceImpl(dio: apiDio);
  final offersRemoteDataSource = OffersRemoteDataSourceImpl(dio: apiDio);
  final servicesRemoteDataSource = ServicesRemoteDataSource(apiDio);

  // 🟢 تصحيح: استخدام عميل الشبكة الصحيح (apiDioV2)
  final notificationsRemoteDataSource = NotificationRemoteDataSourceImpl(dio: apiDioV2);

  // --- Repositories: إضافة إشعارات ---
  final authRepository = AuthRepositoryImpl(authRemoteDataSource, storage: localStorageService);
  final accountSettingsRepository = AccountSettingsRepositoryImpl(accountSettingsRemoteDataSource);
  final newRequestRepository = NewRequestRepositoryImpl(remoteDataSource: newRequestRemoteDataSource);
  final detailsRepository = ServiceRequestDetailsRepositoryImpl(remoteDataSource: detailsRemoteDataSource);
  final offersRepository = OffersRepositoryImpl(remoteDataSource: offersRemoteDataSource);
  final servicesRepository = ServicesRepositoryImpl(servicesRemoteDataSource);

  final notificationsRepository = NotificationRepositoryImpl(remoteDataSource: notificationsRemoteDataSource);

  // --- تهيئة الـ AuthCubit أولاً ---
  final authCubit = AuthCubit(authRepository, localStorageService);
  await authCubit.checkAuthentication();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepositoryImpl>.value(value: authRepository),
        RepositoryProvider<AccountSettingsRepositoryImpl>.value(value: accountSettingsRepository),
        RepositoryProvider<NewRequestRepositoryImpl>.value(value: newRequestRepository),
        RepositoryProvider<ServiceRequestDetailsRepositoryImpl>.value(value: detailsRepository),
        RepositoryProvider<OffersRepositoryImpl>.value(value: offersRepository),
        RepositoryProvider<ServicesRepository>.value(value: servicesRepository),

        RepositoryProvider<NotificationRepository>(
          create: (_) => notificationsRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>.value(value: authCubit),
          // ... (باقي الـ Cubits لديك)
          BlocProvider<LoginCubit>(
            create: (context) => LoginCubit(LoginUseCase(context.read<AuthRepositoryImpl>())),
          ),
          BlocProvider<AccountSettingsCubit>(
            create: (context) => AccountSettingsCubit(
              context.read<AccountSettingsRepositoryImpl>(),
              localStorageService,
              context.read<AuthCubit>(),
            ),
          ),
          BlocProvider<NewRequestCubit>(
            create: (context) => NewRequestCubit(
              createNewRequestUseCase: CreateNewRequestUseCase(repository: context.read<NewRequestRepositoryImpl>()),
            ),
          ),
          BlocProvider<RequestDetailsCubit>(
            create: (context) => RequestDetailsCubit(
              getServiceRequestDetails: GetServiceRequestDetails(context.read<ServiceRequestDetailsRepositoryImpl>()),
            ),
          ),
          BlocProvider<OffersCubit>(
            create: (context) => OffersCubit(
              getOffersForRequest: GetOffersForRequest(context.read<OffersRepositoryImpl>()),
            ),
          ),

          // 🟢 تصحيح NotificationsCubit (السطر 144)
          // تم حذف userId/userRole وتمرير localStorageService
          BlocProvider<NotificationsCubit>(
            create: (context) {
              return NotificationsCubit(
                getNotificationsUseCase: GetNotifications(
                  context.read<NotificationRepository>(),
                ),
                localStorageService: localStorageService, // ✅ تمرير الخدمة المطلوبة
              );
            },
          ),

          // 🟢 تصحيح UnreadCountCubit (السطر 169)
          // تم حذف userId/userRole وتمرير localStorageService
          BlocProvider<UnreadCountCubit>(
            create: (context) {
              final getUnreadCountUseCase = GetUnreadCount(
                context.read<NotificationRepository>(),
              );

              return UnreadCountCubit(
                getUnreadCountUseCase: getUnreadCountUseCase,
                localStorageService: localStorageService, // ✅ تمرير الخدمة المطلوبة
              )..fetchCount();
            },
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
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
