// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/core/auth_client.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/auth/cubit/auth_cubit.dart';
import 'package:homecare/features/login/data/DataSource/auth_remote_data_source.dart';
import 'package:homecare/features/login/data/repository_imp/auth_repository_impl.dart';
import 'package:homecare/features/login/domain/usecases/login_usecase.dart';

import 'features/auth/presentation/pages/auth_gate.dart';
import 'features/login/cubit/login_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // إعداد التبعيات (Dependency Injection)
  final authDio = AuthClient.create();
  final localStorageService = LocalStorageService();
  final authRemoteDataSource = AuthRemoteDataSource(authDio);
  final authRepository = AuthRepositoryImpl(authRemoteDataSource, storage: localStorageService);
  final loginUseCase = LoginUseCase(authRepository);
  final loginCubit = LoginCubit(loginUseCase);

  // إعداد AuthCubit
  final authCubit = AuthCubit();
  await authCubit.checkAuthentication();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
          create: (context) => loginCubit,
        ),
        BlocProvider<AuthCubit>(
          create: (context) => authCubit,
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
    return MaterialApp(
      title: 'HomeCare Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6A5AE0)),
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
      ),
      // ✅ استخدام AuthGate لتحديد الشاشة الأولية بناءً على حالة المصادقة
      home: const AuthGate(),
    );
  }
}