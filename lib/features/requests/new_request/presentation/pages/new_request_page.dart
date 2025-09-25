import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/local_storage_service.dart';
import '../../../../Home/widgets/nav_bar_widget.dart';
import 'package:homecare/core/utils/cities_and_regions.dart';
import 'package:homecare/features/services_management/cubit/services_cubit.dart';
import 'package:homecare/features/services_management/cubit/services_state.dart';
import 'package:homecare/features/services_management/domain/usecases/get_services.dart';
import 'package:homecare/features/services_management/domain/repositories/services_repository.dart';

import '../../cubit/new_request_cubit.dart';

class NewRequestPage extends StatefulWidget {
  const NewRequestPage({super.key});

  @override
  _NewRequestPageState createState() => _NewRequestPageState();
}

class _NewRequestPageState extends State<NewRequestPage> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  // Step 1 Controllers
  String? _selectedServiceType;
  final _descriptionController = TextEditingController();
  final _additionalInfoController = TextEditingController();
  String? _selectedCity;
  String? _selectedRegion;

  // Step 2 State
  String _scheduleType = 'flexible';
  final List<String> _flexibleDays = [];
  final _preferredDateController = TextEditingController();
  final _preferredTimeController = TextEditingController();

  // Step 3 State
  String _budgetType = 'fixed_price';
  final _fixedPriceController = TextEditingController();
  final _hourlyRateController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    _additionalInfoController.dispose();
    _fixedPriceController.dispose();
    _hourlyRateController.dispose();
    _preferredDateController.dispose();
    _preferredTimeController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_formKey.currentState!.validate()) {
      if (_currentStep == 0 && _selectedServiceType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a service before continuing')),
        );
        return;
      }
      setState(() {
        if (_currentStep < 3) {
          _currentStep++;
        }
      });
    }
  }

  void _previousStep() {
    setState(() {
      _currentStep--;
    });
  }

  Future<void> _submitForm() async {
    // ✅ تحقق إضافي لو الجدولة محددة بتاريخ معين
    if (_scheduleType == 'specific') {
      if (_preferredDateController.text.isEmpty || _preferredTimeController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select both date and time')),
        );
        return; // إيقاف الإرسال
      }
    }

    final cubit = context.read<NewRequestCubit>();
    final localStorage = LocalStorageService();
    final userId = await localStorage.getUserId();

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ User not logged in. Please login again.')),
      );
      return;
    }

    // ✅ تحقق إضافي: لو اخترت specific لازم تعبي التاريخ والوقت
    if (_scheduleType == 'specific') {
      if (_preferredDateController.text.isEmpty || _preferredTimeController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select both date and time for your request')),
        );
        return;
      }
    }

    cubit.createNewRequest(
      customerId: int.parse(userId),
      serviceType: _selectedServiceType!,
      city: _selectedCity!,
      region: _selectedRegion!,
      description: _descriptionController.text,
      budgetType: _budgetType == 'fixed_price' ? 'fixed' : 'hourly',
      fixedPriceOffer: double.tryParse(_fixedPriceController.text),
      hourlyRateOffer: double.tryParse(_hourlyRateController.text),
      flexibleScheduleDays: _scheduleType == 'flexible' ? _flexibleDays : null,
      preferredDate: _scheduleType == 'specific' ? _preferredDateController.text : null,
      preferredTime: _scheduleType == 'specific' ? _preferredTimeController.text : null,
      additionalInfo: _additionalInfoController.text.isNotEmpty ? _additionalInfoController.text : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ServicesCubit>(
      create: (context) {
        final servicesRepository = context.read<ServicesRepository>();
        return ServicesCubit(
          getServicesUseCase: GetServicesUseCase(servicesRepository),
        )..fetchServices();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const NavBar(isTablet: false),
              const SizedBox(height: 16),
              _buildProgressBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: BlocListener<NewRequestCubit, NewRequestState>(
                      listener: (context, state) {
                        if (state is NewRequestSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Request created successfully!')),
                          );
                          Navigator.of(context).pop();
                        } else if (state is NewRequestError) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        }
                      },
                      child: Form(
                        key: _formKey,
                        child: _buildCurrentStep(),
                      ),
                    ),
                  ),
                ),
              ),
              _buildNavigationButtons(),
            ],
          ),
        ),
      ),
    );
  }

  // Progress bar
  Widget _buildProgressBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildStepIndicator(0, 'Details'),
          _buildStepIndicator(1, 'Schedule'),
          _buildStepIndicator(2, 'Budget'),
          _buildStepIndicator(3, 'Review'),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int step, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: _currentStep >= step ? const Color(0xFF6A5AE0) : Colors.grey[300],
          child: Icon(Icons.check, size: 16, color: _currentStep >= step ? Colors.white : Colors.grey[600]),
        ),
        const SizedBox(height: 4),
        Text(title, style: TextStyle(color: _currentStep >= step ? const Color(0xFF6A5AE0) : Colors.grey)),
      ],
    );
  }

  // Current Step
  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildStep1();
      case 1:
        return _buildStep2();
      case 2:
        return _buildStep3();
      case 3:
        return _buildStep4();
      default:
        return const SizedBox.shrink();
    }
  }

  // Step 1
  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 1: What do you need help with?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildServicesGrid(),
        if (_selectedServiceType == null)
          const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text('Please select a service', style: TextStyle(color: Colors.red, fontSize: 12)),
          ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _descriptionController,
          decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
          maxLines: 4,
          validator: (value) => value!.isEmpty ? 'Please describe your request' : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _additionalInfoController,
          decoration: const InputDecoration(labelText: 'Additional Info', border: OutlineInputBorder()),
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'City', border: OutlineInputBorder()),
          value: _selectedCity,
          items: CityRegionData.citiesWithRegions.keys
              .map((city) => DropdownMenuItem(value: city, child: Text(city)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _selectedCity = value;
              _selectedRegion = null;
            });
          },
          validator: (value) => value == null ? 'Please select a city' : null,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Region', border: OutlineInputBorder()),
          value: _selectedRegion,
          items: _selectedCity != null
              ? CityRegionData.citiesWithRegions[_selectedCity]!
              .map((region) => DropdownMenuItem(value: region, child: Text(region)))
              .toList()
              : [],
          onChanged: (value) {
            setState(() {
              _selectedRegion = value;
            });
          },
          validator: (value) => value == null ? 'Please select a region' : null,
        ),
      ],
    );
  }

  // Services Grid
  Widget _buildServicesGrid() {
    return BlocBuilder<ServicesCubit, ServicesState>(
      builder: (context, state) {
        if (state is ServicesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ServicesLoaded) {
          return Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: state.services.map((service) {
              final isSelected = _selectedServiceType == service.name;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedServiceType = service.name;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF6A5AE0) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF6A5AE0) : Colors.grey[400]!,
                    ),
                  ),
                  child: Text(
                    service.name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        } else if (state is ServicesError) {
          return Center(child: Text('Error: ${state.message}'));
        }
        return const SizedBox.shrink();
      },
    );
  }

  // Step 2
  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 2: When do you need it?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        RadioListTile<String>(
          title: const Text('Specific Date'),
          value: 'specific',
          groupValue: _scheduleType,
          onChanged: (value) {
            setState(() {
              _scheduleType = value!;
            });
          },
        ),
        RadioListTile<String>(
          title: const Text('Flexible Schedule'),
          value: 'flexible',
          groupValue: _scheduleType,
          onChanged: (value) {
            setState(() {
              _scheduleType = value!;
            });
          },
        ),
        const SizedBox(height: 16),
        if (_scheduleType == 'specific') ...[
          TextFormField(
            controller: _preferredDateController,
            decoration: const InputDecoration(labelText: 'Preferred Date', border: OutlineInputBorder()),
            readOnly: true,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2030),
              );
              if (date != null) {
                _preferredDateController.text = date.toString().split(' ')[0];
              }
            },
            validator: (value) => _scheduleType == 'specific' && value!.isEmpty ? 'Please select a date' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _preferredTimeController,
            decoration: const InputDecoration(labelText: 'Preferred Time', border: OutlineInputBorder()),
            readOnly: true,
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                    child: child!,
                  );
                },
              );
              if (time != null) {
                // تنسيق الساعة والدقيقة بإضافة صفر بادئ إذا كان الرقم أقل من 10
                final hour = time.hour.toString().padLeft(2, '0');
                final minute = time.minute.toString().padLeft(2, '0');

                // تعيين القيمة بالنص بصيغة 24 ساعة مع إضافة الثواني
                _preferredTimeController.text = '$hour:$minute:00';
              }
            },
            validator: (value) => _scheduleType == 'specific' && value!.isEmpty ? 'Please select a time' : null,
          ),
        ],
        if (_scheduleType == 'flexible') ...[
          const Text('Select flexible days:', style: TextStyle(fontWeight: FontWeight.bold)),
          _buildFlexibleDayCheckbox('Monday'),
          _buildFlexibleDayCheckbox('Tuesday'),
          _buildFlexibleDayCheckbox('Wednesday'),
          _buildFlexibleDayCheckbox('Thursday'),
          _buildFlexibleDayCheckbox('Friday'),
          _buildFlexibleDayCheckbox('Saturday'),
          _buildFlexibleDayCheckbox('Sunday'),
        ],
      ],
    );
  }

  // Step 3
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 3: What\'s your budget?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        RadioListTile<String>(
          title: const Text('Fixed Price'),
          value: 'fixed_price',
          groupValue: _budgetType,
          onChanged: (value) {
            setState(() {
              _budgetType = value!;
            });
          },
        ),
        RadioListTile<String>(
          title: const Text('Hourly Rate'),
          value: 'hourly_rate',
          groupValue: _budgetType,
          onChanged: (value) {
            setState(() {
              _budgetType = value!;
            });
          },
        ),
        const SizedBox(height: 16),
        if (_budgetType == 'fixed_price')
          TextFormField(
            controller: _fixedPriceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Fixed Price Offer', border: OutlineInputBorder()),
            validator: (value) => value!.isEmpty || double.tryParse(value) == null ? 'Please enter a valid price' : null,
          ),
        if (_budgetType == 'hourly_rate')
          TextFormField(
            controller: _hourlyRateController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Hourly Rate Offer', border: OutlineInputBorder()),
            validator: (value) => value!.isEmpty || double.tryParse(value) == null ? 'Please enter a valid rate' : null,
          ),
      ],
    );
  }

  // Step 4
  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 4: Review your Request', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildReviewItem('Service Type', _selectedServiceType!),
        _buildReviewItem('Description', _descriptionController.text),
        if (_additionalInfoController.text.isNotEmpty)
          _buildReviewItem('Additional Info', _additionalInfoController.text),
        _buildReviewItem('City', _selectedCity!),
        _buildReviewItem('Region', _selectedRegion!),
        _buildReviewItem('Schedule Type', _scheduleType == 'specific' ? 'Specific Date' : 'Flexible Schedule'),
        if (_scheduleType == 'specific') ...[
          _buildReviewItem('Preferred Date', _preferredDateController.text),
          _buildReviewItem('Preferred Time', _preferredTimeController.text),
        ],
        if (_scheduleType == 'flexible')
          _buildReviewItem('Flexible Days', _flexibleDays.join(', ')),
        _buildReviewItem('Budget Type', _budgetType == 'fixed_price' ? 'Fixed Price' : 'Hourly Rate'),
        if (_budgetType == 'fixed_price')
          _buildReviewItem('Fixed Price Offer', '${_fixedPriceController.text}'),
        if (_budgetType == 'hourly_rate')
          _buildReviewItem('Hourly Rate Offer', '${_hourlyRateController.text}'),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildFlexibleDayCheckbox(String day) {
    return CheckboxListTile(
      title: Text(day),
      value: _flexibleDays.contains(day.toLowerCase()),
      onChanged: (value) {
        setState(() {
          if (value == true) {
            _flexibleDays.add(day.toLowerCase());
          } else {
            _flexibleDays.remove(day.toLowerCase());
          }
        });
      },
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentStep > 0)
            ElevatedButton(
              onPressed: _previousStep,
              child: const Text('Back'),
            ),
          const Spacer(),
          if (_currentStep < 3)
            ElevatedButton(
              onPressed: _nextStep,
              child: const Text('Continue'),
            ),
          if (_currentStep == 3)
            BlocBuilder<NewRequestCubit, NewRequestState>(
              builder: (context, state) {
                if (state is NewRequestLoading) {
                  return const CircularProgressIndicator();
                }
                return ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text('Send Request'),
                );
              },
            ),
        ],
      ),
    );
  }
}