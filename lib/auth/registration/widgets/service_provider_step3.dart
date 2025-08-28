import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/register_cubit.dart';

class ServiceProviderStep3 extends StatelessWidget {
  const ServiceProviderStep3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Service Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Let's specify what services you offer", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        // ... (أضف حقول الخدمات والخبرة هنا)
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
                onPressed: () => context.read<RegisterCubit>().nextStep(),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6A5AE0)),
                child: const Text('Next Step', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}