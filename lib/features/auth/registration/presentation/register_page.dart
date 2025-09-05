// lib/features/auth/registration/presentation/register_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ✅ تجنب التكرار: استورد فقط من register_state
import '../../data/remote/auth_api.dart';
import '../../data/remote/auth_client.dart';
import '../../domain/repositories/auth_repository_impl.dart';
import '../../domain/usecases/register_homeowner_usecase.dart';
import '../../domain/usecases/register_provider_usecase.dart';
import '../cubit/register_state.dart';
import '../cubit/register_cubit.dart';
import '../widgets/homeowner_form.dart';
import '../widgets/service_provider_stepper.dart';

// ... باقي الاستيرادات

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(
        RegisterHomeownerUseCase(
          AuthRepositoryImpl(
            AuthApi(
              AuthClient.create(),
            ),
          ),
        ),
        RegisterProviderUseCase(
          AuthRepositoryImpl(
            AuthApi(
              AuthClient.create(),
            ),
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if (state.status == RegisterStatus.success) {
                // ... النجاح
              } else if (state.status == RegisterStatus.failure) {
                // ... الفشل
              }
            },
            builder: (context, state) {
              // ✅ تأكد من أن state ليس null
              if (state == null) return Container();

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ... باقي الكود
                      const _UserTypeToggleButtons(),
                      const SizedBox(height: 30),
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
        // ✅ تأكد من أن state ليس null
        if (state == null) return Container();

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
                state.userType == UserType.serviceProvider,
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