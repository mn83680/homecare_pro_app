import 'package:flutter/material.dart';

class HomeownerForm extends StatelessWidget {
  const HomeownerForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ... (هنا تضع حقول نموذج مالك المنزل كاملةً)
        const TextField(decoration: InputDecoration(labelText: 'First Name')),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6A5AE0),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('Create Account', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}