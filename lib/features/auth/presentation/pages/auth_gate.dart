import 'package:flutter/material.dart';
import 'package:homecare/features/home/presentation/pages/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return BlocBuilder<AuthCubit, AuthState>(
  //     builder: (context, state) {
  //       if (state is AuthAuthenticated) {
  //         // إذا كان المستخدم مسجل دخول، اعرض HomePage
  //         return const MainScreen();
  //       } else {
  //         // إذا كان المستخدم زائراً، اعرض LoginPage
  //         return const LoginPage();
  //       }
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // ✅ قم دائمًا بعرض HomePage
    return const MainScreen();
  }
}