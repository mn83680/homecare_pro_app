import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/register_cubit.dart';
import '../widgets/homeowner_form.dart';
import '../widgets/service_provider_stepper.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ✅ زر الرجوع للخلف
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      margin: const EdgeInsets.only(left: 0, top: 16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,

                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, size: 22, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                        style: IconButton.styleFrom(
                          padding: const EdgeInsets.all(12),
                        ),
                      ),
                    ),
                  ),


                  const SizedBox(height: 10),
                  const Text(
                    'Create Your Account',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Join HomeCare Pro today',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  const _UserTypeToggleButtons(),
                  const SizedBox(height: 30),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      if (state.userType == UserType.homeowner) {
                        return const HomeownerForm();
                      } else {
                        return const ServiceProviderStepper();
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text("Already have an account? Log in"),
                ],
              ),
            ),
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
              _buildButton(context, 'I\'m a Homeowner',
                  state.userType == UserType.homeowner, activeColor,
                      () => context.read<RegisterCubit>().setUserType(UserType.homeowner)),
              _buildButton(context, 'I\'m a Service Provider',
                  state.userType == UserType.serviceProvider, activeColor,
                      () => context.read<RegisterCubit>().setUserType(UserType.serviceProvider)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildButton(BuildContext context, String text, bool isSelected,
      Color activeColor, VoidCallback onPressed) {
    return Expanded(
      child: GestureDetector (
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                  color: isSelected ? activeColor : Colors.transparent,
                  width: 3.0,
                )),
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