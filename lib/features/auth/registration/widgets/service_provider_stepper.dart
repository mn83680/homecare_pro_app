// lib/features/auth/registration/widgets/service_provider_stepper.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homecare/features/auth/registration/widgets/service_provider_step1.dart';
import 'package:homecare/features/auth/registration/widgets/service_provider_step2.dart';
import 'package:homecare/features/auth/registration/widgets/service_provider_step3.dart';
import 'package:homecare/features/auth/registration/widgets/service_provider_step4.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart'; // ✅ تم الاستيراد

class ServiceProviderStepper extends StatelessWidget {
  const ServiceProviderStepper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        // ✅ تحقق من أن state ليس null
        if (state == null) return Container();

        return Column(
          children: [
            _StepIndicator(currentStep: state.serviceProviderStep),
            const SizedBox(height: 30),
            _buildStep(state.serviceProviderStep),
          ],
        );
      },
    );
  }

  Widget _buildStep(int step) {
    switch (step) {
      case 1:
        return const ServiceProviderStep1();
      case 2:
        return const ServiceProviderStep2();
      case 3:
        return const ServiceProviderStep3();
      case 4:
        return const ServiceProviderStep4();
      default:
        return const ServiceProviderStep1();
    }
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStepIcon(1, 'Basic Info', context),
        _buildStepIcon(2, 'Business Details', context),
        _buildStepIcon(3, 'Services', context),
        _buildStepIcon(4, 'Profile', context),
      ],
    );
  }

  Widget _buildStepIcon(int step, String label, BuildContext context) {
    final bool isActive = currentStep >= step;
    final bool isCompleted = currentStep > step;
    final Color activeColor = Theme.of(context).colorScheme.primary;

    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? activeColor
                : (isActive ? Colors.white : Colors.grey[200]),
            border: Border.all(
                color: isActive ? activeColor : Colors.grey.shade400),
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 24)
                : Text(
              '$step',
              style: TextStyle(
                color: isActive ? activeColor : Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? activeColor : Colors.grey[600],
          ),
        ),
      ],
    );
  }
}