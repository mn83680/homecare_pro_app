// lib/features/auth/registration/widgets/service_provider_step3.dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/utils/cities_and_regions.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class ServiceProviderStep3 extends StatefulWidget {
  const ServiceProviderStep3({super.key});

  @override
  State<ServiceProviderStep3> createState() => _ServiceProviderStep3State();
}

class _ServiceProviderStep3State extends State<ServiceProviderStep3> {
  final _formKey = GlobalKey<FormState>();

  final List<String> _yearsInBusinessOptions = ['1', '2', '3', '4', '5+'];
  final List<String> _employeeCountOptions = ['1-3', '4-10', '11-20', '20+'];

  final List<String> _serviceCategoriesOptions = [
    'Plumbing',
    'Electrical',
    'Cleaning',
    'Painting',
    'Gardening',
    'Carpentry',
    'HVAC',
    'Roofing',
    'Flooring',
  ];

  List<String> _selectedCategories = [];
  String? _selectedYears;
  String? _selectedEmployees;
  List<String> _selectedRegions = [];

  Widget _buildCategoryGrid() {
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 2.8,
          ),
          itemCount: _serviceCategoriesOptions.length,
          itemBuilder: (context, index) {
            final category = _serviceCategoriesOptions[index];
            final isSelected = _selectedCategories.contains(category);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedCategories.remove(category);
                  } else {
                    _selectedCategories.add(category);
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6A5AE0) : Colors.white,
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF6A5AE0) : const Color(0xFFD3D3D3),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    if (isSelected)
                      const Icon(
                        Icons.check_circle_outline,
                        color: Colors.white,
                      )
                    else
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFD3D3D3),
                            width: 1.5,
                          ),
                        ),
                      ),
                    const SizedBox(width: 8),
                    Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Service Details',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Let's specify what services you offer",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF999999),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Service Categories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 16),
              _buildCategoryGrid(),
              const SizedBox(height: 16),
              const Text(
                'Years in Business',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(color: const Color(0xFFD3D3D3)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DropdownButtonHideUnderline(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: _selectedYears,
                    hint: const Text('Select experience'),
                    items: _yearsInBusinessOptions
                        .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedYears = v),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    validator: (v) => v == null ? 'Please select years in business' : null,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Number of Employees',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(color: const Color(0xFFD3D3D3)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DropdownButtonHideUnderline(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: _selectedEmployees,
                    hint: const Text('Select size'),
                    items: _employeeCountOptions
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedEmployees = v),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    validator: (v) => v == null ? 'Please select number of employees' : null,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Service Regions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(color: const Color(0xFFD3D3D3)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  children: [
                    if (_selectedRegions.isNotEmpty)
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: _selectedRegions.map((region) {
                          return Chip(
                            label: Text(
                              region,
                              style: const TextStyle(color: Colors.white),
                            ),
                            backgroundColor: const Color(0xFF6A5AE0),
                            onDeleted: () {
                              setState(() {
                                _selectedRegions.remove(region);
                              });
                            },
                            deleteIcon: const Icon(
                              Icons.cancel,
                              color: Colors.white,
                              size: 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          );
                        }).toList(),
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButtonFormField<String>(
                              isExpanded: true,
                              value: null, // Always null for a fresh selection
                              hint: const Text('Select regions where you provide services...'),
                              items: CityRegionData.cities.expand((city) {
                                return CityRegionData.citiesWithRegions[city]!.map((region) {
                                  final fullRegionName = '$region ($city)';
                                  return DropdownMenuItem(
                                    value: fullRegionName,
                                    child: Text(fullRegionName),
                                  );
                                });
                              }).toList(),
                              onChanged: (v) {
                                if (v != null && !_selectedRegions.contains(v)) {
                                  setState(() {
                                    _selectedRegions.add(v);
                                  });
                                }
                              },
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                              validator: (v) => _selectedRegions.isEmpty
                                  ? 'Please select at least one region.'
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.read<RegisterCubit>().previousStep(),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF6A5AE0)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back_rounded, color: Color(0xFF6A5AE0)),
                          SizedBox(width: 8),
                          Text(
                            'Previous',
                            style: TextStyle(color: Color(0xFF6A5AE0)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: BlocBuilder<RegisterCubit, RegisterState>(
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: state.status == RegisterStatus.loading
                              ? null
                              : () {
                            if (_formKey.currentState!.validate()) {
                              if (_selectedCategories.isEmpty || _selectedRegions.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please select at least one category and one region.",
                                    ),
                                  ),
                                );
                                return;
                              }

                              context.read<RegisterCubit>().setStep3Data(
                                serviceCategories: _selectedCategories,
                                serviceRegions: _selectedRegions,
                                employeeCount: _selectedEmployees!,
                                yearsInBusiness: _selectedYears!,
                              );
                              context.read<RegisterCubit>().nextStep();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6A5AE0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            minimumSize: const Size(double.infinity, 50),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Next Step',
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward_rounded, color: Colors.white),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: Text.rich(
                  TextSpan(
                    text: 'Already have an account? ',
                    style: const TextStyle(color: Color(0xFF999999)),
                    children: [
                      TextSpan(
                        text: 'Log In',
                        style: const TextStyle(
                          color: Color(0xFF6A5AE0),
                          fontWeight: FontWeight.bold,
                        ),
                        // TODO: Add navigation to login screen
                        recognizer: TapGestureRecognizer(),
                      ),
                    ],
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