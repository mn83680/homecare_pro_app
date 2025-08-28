import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/register_cubit.dart';

class ServiceProviderStep1 extends StatelessWidget {
  const ServiceProviderStep1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Basic Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Let's start with your basic details",
            style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 24),
        const TextField(
            decoration: InputDecoration(labelText: 'Company/Business Name')),
        // ... (أضف باقي الحقول هنا)
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => context.read<RegisterCubit>().nextStep(),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6A5AE0),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Next Step', style: TextStyle(color: Colors.white)),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ],
          ),
        ),
      ],
    );
  }
}