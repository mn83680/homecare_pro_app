import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/cities_and_regions.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class ServiceProviderStep2 extends StatefulWidget {
  const ServiceProviderStep2({super.key});

  @override
  State<ServiceProviderStep2> createState() => _ServiceProviderStep2State();
}

class _ServiceProviderStep2State extends State<ServiceProviderStep2> {
  final _formKey = GlobalKey<FormState>();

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
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Business Location',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Enter your main business address",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              // ✅ تم تصحيح الخطأ هنا
              DropdownButtonFormField<String>(
                value: state.city.isEmpty ? null : state.city,
                decoration: _inputDecoration("City", Icons.location_city_outlined),
                items: CityRegionData.citiesWithRegions.keys
                    .map((city) => DropdownMenuItem(value: city, child: Text(city)))
                    .toList(),
                onChanged: (value) {
                  context.read<RegisterCubit>().onCityChanged(value);
                },
                validator: (value) => value == null || value.isEmpty ? "Please select a city" : null,
              ),
              const SizedBox(height: 16),
              // ✅ تم تصحيح الخطأ هنا
              DropdownButtonFormField<String>(
                value: state.region.isEmpty ? null : state.region,
                decoration: _inputDecoration("Region", Icons.location_on_outlined),
                items: state.availableRegions
                    .map((region) => DropdownMenuItem(value: region, child: Text(region)))
                    .toList(),
                onChanged: (value) {
                  context.read<RegisterCubit>().onRegionChanged(value);
                },
                validator: (value) => value == null || value.isEmpty ? "Please select a region" : null,
              ),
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
                      onPressed: state.status == RegisterStatus.loading
                          ? null
                          : () {
                        if (_formKey.currentState!.validate()) {
                          context.read<RegisterCubit>().setStep2Data(
                            city: state.city,
                            region: state.region,
                          );
                          context.read<RegisterCubit>().nextStep();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6A5AE0),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Text(
                        'Next Step',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}