// lib/features/auth/registration/presentation/register_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/homeowner_form.dart';
import '../../../core/auth_client.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(AuthClient.create()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Create Homeowner Account'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          // ✅ تم إزالة BlocConsumer لأن BlocListener موجود بالفعل داخل HomeownerForm
          //    وهو المكان الأنسب للتعامل مع عرض الـ Snackbars والتنقل.
          child: HomeownerForm(),
        ),
      ),
    );
  }
}

// تم حذف ويدجت _UserTypeToggleButtons بالكامل لأنه لم يعد مطلوباً