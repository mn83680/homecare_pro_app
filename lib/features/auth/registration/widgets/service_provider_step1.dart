// lib/features/auth/registration/widgets/service_provider_step1.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class ServiceProviderStep1 extends StatefulWidget {
  const ServiceProviderStep1({super.key});

  @override
  State<ServiceProviderStep1> createState() => _ServiceProviderStep1State();
}

class _ServiceProviderStep1State extends State<ServiceProviderStep1> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyNameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _companyNameController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal & Company Information',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Please enter your personal and company details",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          TextFormField(
            controller: _companyNameController,
            decoration: _inputDecoration("Company Name", Icons.business_center_outlined),
            validator: (value) =>
            value == null || value.isEmpty ? "Company name is required" : null,
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _firstNameController,
            decoration: _inputDecoration("First Name", Icons.person_outline),
            validator: (value) =>
            value == null || value.isEmpty ? "First name is required" : null,
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _lastNameController,
            decoration: _inputDecoration("Last Name", Icons.person_outline),
            validator: (value) =>
            value == null || value.isEmpty ? "Last name is required" : null,
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration("Email", Icons.email_outlined),
            validator: (value) {
              if (value == null || value.isEmpty) return "Email is required";
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return "Enter a valid email";
              return null;
            },
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: _inputDecoration("Phone Number", Icons.phone_outlined),
            validator: (value) =>
            value == null || value.isEmpty ? "Phone is required" : null,
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: _passwordController,
            obscureText: true,
            decoration: _inputDecoration("Password", Icons.lock_outline),
            validator: (value) {
              if (value == null || value.isEmpty) return "Password is required";
              if (value.length < 6) return "Password must be at least 6 characters";
              return null;
            },
          ),
          const SizedBox(height: 24),

          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              return ElevatedButton(
                onPressed: state.status == RegisterStatus.loading
                    ? null
                    : () {
                  if (_formKey.currentState!.validate()) {
                    context.read<RegisterCubit>().setStep1Data(
                      email: _emailController.text,
                      password: _passwordController.text,
                      firstName: _firstNameController.text,
                      lastName: _lastNameController.text,
                      phone: _phoneController.text,
                      companyName: _companyNameController.text,
                    );
                    context.read<RegisterCubit>().nextStep();
                  }
                },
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
              );
            },
          ),
        ],
      ),
    );
  }
}