// lib/features/auth/registration/widgets/service_provider_step4.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class ServiceProviderStep4 extends StatefulWidget {
  const ServiceProviderStep4({super.key});

  @override
  State<ServiceProviderStep4> createState() => _ServiceProviderStep4State();
}

class _ServiceProviderStep4State extends State<ServiceProviderStep4> {
  final _formKey = GlobalKey<FormState>();
  final _bioController = TextEditingController();
  final _hourlyRateController = TextEditingController();
  final List<String> _selectedAvailability = [];
  final List<PlatformFile> _selectedImages = []; // ✅ تم إضافة قائمة لتخزين الصور المختارة
  bool _agreedToTerms = false;

  final List<String> _daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  void dispose() {
    _bioController.dispose();
    _hourlyRateController.dispose();
    super.dispose();
  }

  void _onDaySelected(String day, bool isSelected) {
    setState(() {
      if (isSelected) {
        _selectedAvailability.add(day);
      } else {
        _selectedAvailability.remove(day);
      }
    });
  }

  // ✅ دالة لاختيار الصور
  Future<void> _pickImages() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      withData: true,
    );

    if (result != null) {
      setState(() {
        _selectedImages.clear(); // مسح الصور السابقة
        // يمكنك هنا تحديد حد أقصى لعدد الصور
        _selectedImages.addAll(result.files.take(5));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile Setup',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Final details to complete your profile",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            const Text(
              'Professional Bio',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _bioController,
              decoration: InputDecoration(
                hintText: 'Tell potential clients about your experience, expertise, and approach...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 4,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a bio';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Hourly Rate (\$)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _hourlyRateController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Your hourly rate',
                prefixText: '\$',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your hourly rate or 0';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter 0 if you prefer to provide custom quotes',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 24),
            const Text(
              'Availability Schedule',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3,
              ),
              itemCount: _daysOfWeek.length,
              itemBuilder: (context, index) {
                final day = _daysOfWeek[index];
                return InkWell(
                  onTap: () {
                    _onDaySelected(day, !_selectedAvailability.contains(day));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _selectedAvailability.contains(day) ? const Color(0xFF6A5AE0) : Colors.white,
                      border: Border.all(
                        color: _selectedAvailability.contains(day) ? const Color(0xFF6A5AE0) : Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      day,
                      style: TextStyle(
                        color: _selectedAvailability.contains(day) ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            const Text(
              'Set your weekly availability schedule',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 24),
            const Text(
              'Portfolio Images (Optional)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // ✅ استخدام InkWell لجعل الـ Container قابلاً للضغط
            InkWell(
              onTap: _pickImages,
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, style: BorderStyle.solid, width: 1.0),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cloud_upload_outlined, size: 40, color: Color(0xFF6A5AE0)),
                      SizedBox(height: 8),
                      Text('Drag & drop images or click to browse', style: TextStyle(color: Color(0xFF6A5AE0))),
                      SizedBox(height: 4),
                      Text('You can add up to 5 images of your past work', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ),
            // ✅ عرض أسماء الملفات التي تم اختيارها
            if (_selectedImages.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Selected images:', style: TextStyle(fontWeight: FontWeight.bold)),
                    ..._selectedImages.map((file) => Text(file.name)),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: _agreedToTerms,
                  onChanged: (bool? value) {
                    setState(() {
                      _agreedToTerms = value ?? false;
                    });
                  },
                ),
                Flexible(
                  child: RichText(
                    text: TextSpan(
                      text: 'I agree to the ',
                      style: const TextStyle(color: Colors.black),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Terms of Service',
                          style: const TextStyle(color: Color(0xFF6A5AE0)),
                          // يمكنك إضافة onTap هنا
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: const TextStyle(color: Color(0xFF6A5AE0)),
                          // يمكنك إضافة onTap هنا
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => context.read<RegisterCubit>().previousStep(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.arrow_back, color: Colors.black),
                      SizedBox(width: 8),
                      Text('Previous', style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state.status == RegisterStatus.loading || !_agreedToTerms || _selectedAvailability.isEmpty || _bioController.text.isEmpty
                            ? null
                            : () {
                          if (_formKey.currentState!.validate() && _agreedToTerms) {
                            context.read<RegisterCubit>().setStep4Data(
                              bio: _bioController.text,
                              availability: _selectedAvailability,
                            );
                            context.read<RegisterCubit>().submitProviderRegistration();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6A5AE0),
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: state.status == RegisterStatus.loading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                          'Complete Registration',
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}