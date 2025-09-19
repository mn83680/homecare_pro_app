// lib/features/auth/registration/widgets/homeowner_form.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/cities_and_regions.dart';
import '../../login/presentaion/screen/login_screen.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class HomeownerForm extends StatelessWidget {
  HomeownerForm({super.key});

  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final ValueNotifier<bool> _agreeToTerms = ValueNotifier(false);

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state.status == RegisterStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Account created successfully")),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => LoginPage()),
          );
        } else if (state.status == RegisterStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error ?? "Registration failed"),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // First Name
              TextFormField(
                controller: _firstNameController,
                decoration: _inputDecoration("First Name"),
                validator: (value) =>
                value!.isEmpty ? "Enter your first name" : null,
              ),
              const SizedBox(height: 12),

              // Last Name
              TextFormField(
                controller: _lastNameController,
                decoration: _inputDecoration("Last Name"),
                validator: (value) =>
                value!.isEmpty ? "Enter your last name" : null,
              ),
              const SizedBox(height: 12),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: _inputDecoration("Email"),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                value!.contains("@") ? null : "Enter a valid email",
              ),
              const SizedBox(height: 12),

              // Phone
              TextFormField(
                controller: _phoneController,
                decoration: _inputDecoration("Phone"),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                value!.length < 9 ? "Enter valid phone number" : null,
              ),
              const SizedBox(height: 12),

              // --- City Dropdown ---
              BlocBuilder<RegisterCubit, RegisterState>(
                builder: (context, state) {
                  return DropdownButtonFormField<String>(
                    decoration: _inputDecoration("City"),
                    value: state.city.isEmpty ? null : state.city,
                    items: CityRegionData.citiesWithRegions.keys
                        .map((city) => DropdownMenuItem(
                      value: city,
                      child: Text(city),
                    ))
                        .toList(),
                    onChanged: (value) {
                      context.read<RegisterCubit>().onCityChanged(value);
                    },
                    validator: (value) =>
                    value == null || value.isEmpty ? "Select a city" : null,
                  );
                },
              ),
              const SizedBox(height: 12),

              // --- Region Dropdown ---
              BlocBuilder<RegisterCubit, RegisterState>(
                builder: (context, state) {
                  return DropdownButtonFormField<String>(
                    decoration: _inputDecoration("Region"),
                    value: state.region.isEmpty ? null : state.region,
                    items: state.availableRegions
                        .map((region) => DropdownMenuItem(
                      value: region,
                      child: Text(region),
                    ))
                        .toList(),
                    onChanged: state.availableRegions.isEmpty
                        ? null
                        : (value) {
                      context.read<RegisterCubit>().onRegionChanged(value);
                    },
                    validator: (value) => value == null || value.isEmpty
                        ? "Select a region"
                        : null,
                  );
                },
              ),
              const SizedBox(height: 12),

              // Password
              TextFormField(
                controller: _passwordController,
                decoration: _inputDecoration("Password"),
                obscureText: true,
                validator: (value) =>
                value!.length < 6 ? "Password must be at least 6 chars" : null,
              ),
              const SizedBox(height: 12),

              // Confirm Password
              TextFormField(
                controller: _confirmPasswordController,
                decoration: _inputDecoration("Confirm Password"),
                obscureText: true,
                validator: (value) =>
                value != _passwordController.text ? "Passwords do not match" : null,
              ),
              const SizedBox(height: 12),

              // Terms Checkbox
              ValueListenableBuilder<bool>(
                valueListenable: _agreeToTerms,
                builder: (context, agree, _) {
                  return Row(
                    children: [
                      Checkbox(
                        value: agree,
                        onChanged: (val) {
                          _agreeToTerms.value = val ?? false;
                        },
                      ),
                      const Expanded(
                        child: Text("I agree to the terms and conditions"),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),

              // Create Account Button
              BlocBuilder<RegisterCubit, RegisterState>(
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state.status == RegisterStatus.loading
                          ? null
                          : () {
                        if (_formKey.currentState!.validate() &&
                            _agreeToTerms.value) {
                          context.read<RegisterCubit>().registerHomeowner(
                            email: _emailController.text,
                            firstName: _firstNameController.text,
                            lastName: _lastNameController.text,
                            phone: _phoneController.text,
                            city: state.city,
                            region: state.region,
                            password: _passwordController.text,
                          );
                        } else if (!_agreeToTerms.value) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                              Text('Please agree to the terms'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A5AE0),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: state.status == RegisterStatus.loading
                          ? const SizedBox(
                        height: 24,
                        width: 24,
                        child:
                        CircularProgressIndicator(color: Colors.white),
                      )
                          : const Text(
                        'Create Account',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Already have an account?
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: const Text(
                    'Already have an account? Log in',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
