// lib/features/auth/registration/presentation/register_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/registration/widgets/homeowner_form.dart'; // مسار homeowner_form.dart

import '../../../core/auth_client.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';
import '../widgets/service_provider_stepper.dart'; // مسار service_provider_stepper.dart

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // ✅ إنشاء RegisterCubit باستخدام AuthClient مباشرة
      create: (context) => RegisterCubit(AuthClient.create()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if (state.status == RegisterStatus.success) {
                // يمكنك إضافة منطق التنقل إلى صفحة أخرى هنا
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم التسجيل بنجاح!')),
                );
              } else if (state.status == RegisterStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error ?? 'خطأ في التسجيل')),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Toggle Buttons
                      const _UserTypeToggleButtons(),
                      const SizedBox(height: 30),
                      // Forms
                      if (state.userType == UserType.homeowner)
                        HomeownerForm()
                      else
                        const ServiceProviderStepper(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _UserTypeToggleButtons extends StatelessWidget {
  const _UserTypeToggleButtons();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final activeColor = Theme.of(context).colorScheme.primary;
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(2.0),
          ),
          child: Row(
            children: [
              _buildButton(
                context,
                'I\'m a Homeowner',
                state.userType == UserType.homeowner,
                activeColor,
                    () => context.read<RegisterCubit>().setUserType(UserType.homeowner),
              ),
              _buildButton(
                context,
                'I\'m a Service Provider',
                state?.userType == UserType.serviceProvider,
                activeColor,
                    () => context.read<RegisterCubit>().setUserType(UserType.serviceProvider),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildButton(
      BuildContext context,
      String text,
      bool isSelected,
      Color activeColor,
      VoidCallback onPressed,
      ) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? activeColor : Colors.transparent,
                width: 3.0,
              ),
            ),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? activeColor : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}