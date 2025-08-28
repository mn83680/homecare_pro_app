import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/register_cubit.dart';

class ServiceProviderStep4 extends StatelessWidget {
  const ServiceProviderStep4({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Profile Setup', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Final details to complete your profile", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        // ... (أضف حقول النبذة التعريفية والسعر هنا)
        const SizedBox(height: 24),
        Row(
          children: [
            OutlinedButton(
              onPressed: () => context.read<RegisterCubit>().previousStep(),
              child: const Text('Previous'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () { /* Final submission logic goes here */ },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6A5AE0)),
                child: const Text('Complete Registration', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}