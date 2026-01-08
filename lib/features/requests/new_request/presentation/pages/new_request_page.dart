// lib/features/requests/new_request/presentation/pages/new_request_page.dart

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

// استيراد الـ Cubits والـ UseCases القديمة
import 'package:homecare/features/requests/new_request/cubit/description_gen_cubit.dart';
import 'package:homecare/features/requests/new_request/cubit/description_gen_state.dart';
import 'package:homecare/features/requests/new_request/domain/usecases/generate_description_usecase.dart';

// ✅ استيراد الـ Cubit والـ Models والـ UseCases الجديدة (Automation)
import 'package:homecare/features/requests/new_request/cubit/automation_cubit.dart';
import 'package:homecare/features/requests/new_request/domain/usecases/automation_usecases.dart';
import 'package:homecare/features/requests/new_request/data/models/ai_draft_model.dart';

import '../../../../../core/local_storage_service.dart';
import '../../../../Home/widgets/nav_bar_widget.dart';
import 'package:homecare/core/utils/cities_and_regions.dart';
import 'package:homecare/features/services_management/cubit/services_cubit.dart';
import 'package:homecare/features/services_management/cubit/services_state.dart';
import 'package:homecare/features/services_management/domain/usecases/get_services.dart';
import 'package:homecare/features/services_management/domain/repositories/services_repository.dart';

import '../../cubit/new_request_cubit.dart';

/// يحدد الوضع الحالي للشاشة
enum PageMode { selection, manual, aiReview }

class NewRequestPage extends StatefulWidget {
  const NewRequestPage({super.key});

  @override
  _NewRequestPageState createState() => _NewRequestPageState();
}

class _NewRequestPageState extends State<NewRequestPage> {
  // --- Global UI State ---
  PageMode _currentMode = PageMode.selection;
  final _picker = ImagePicker();

  // --- Manual Form State ---
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  /// المسار الأصلي الذي اختاره المستخدم (للمسار اليدوي)
  String? _problemImagePath;

  /// المسار النهائي الجاهز للرفع (بعد الضغط/التحويل)
  String? _uploadReadyImagePath;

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

  // قيود الصورة حسب الـ API
  static const _allowedImageExt = ['.jpg', '.jpeg', '.png', '.webp', '.gif', '.bmp'];
  static const _maxBytes = 10 * 1024 * 1024;

  @override
  void initState() {
    super.initState();
    _descriptionController.addListener(() => setState(() {}));
  }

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

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? Colors.red.shade600 : null,
      ),
    );
  }

  // --- Helpers for Formatting AI Response ---

  /// استخراج النطاق السعري وعرضه بصيغة: Min - Max
  String _formatBudgetRange(String raw) {
    if (raw.isEmpty) return 'Not available';

    // البحث عن min_price و max_price داخل النص القادم
    final minMatch = RegExp(r'min_price:\s*([\d\.]+)').firstMatch(raw);
    final maxMatch = RegExp(r'max_price:\s*([\d\.]+)').firstMatch(raw);

    if (minMatch != null && maxMatch != null) {
      final minVal = double.tryParse(minMatch.group(1)!)?.toStringAsFixed(0) ?? minMatch.group(1);
      final maxVal = double.tryParse(maxMatch.group(1)!)?.toStringAsFixed(0) ?? maxMatch.group(1);
      return '\$ $minVal - \$ $maxVal';
    }

    // محاولة بديلة: البحث عن estimated_price إذا لم يوجد نطاق
    final estMatch = RegExp(r'estimated_price:\s*([\d\.]+)').firstMatch(raw);
    if (estMatch != null) {
      final val = double.tryParse(estMatch.group(1)!)?.toStringAsFixed(0) ?? estMatch.group(1);
      return '\$ $val (Estimated)';
    }

    // إذا فشل كل شيء، نعرض النص كما هو (أو جزء منه)
    return raw.replaceAll('{', '').replaceAll('}', '');
  }

  /// استخراج التاريخ فقط من النص المعقد
  String _formatRecommendedTime(String raw) {
    if (raw.isEmpty) return 'Flexible';
    // البحث عن القيمة بعد value: وحتى الفاصلة
    final valMatch = RegExp(r'value:\s*([^,}]+)').firstMatch(raw);
    if (valMatch != null) {
      return valMatch.group(1)!.trim();
    }
    return raw.replaceAll('{', '').replaceAll('}', '');
  }

  /// استخراج السعر التقديري (رقم واحد) لتعبئته في الحقل اليدوي
  String _extractSinglePriceForField(String raw) {
    // الأولوية لـ estimated_price
    final estMatch = RegExp(r'estimated_price:\s*([\d\.]+)').firstMatch(raw);
    if (estMatch != null) return estMatch.group(1)!;

    // ثم min_price كخيار بديل
    final minMatch = RegExp(r'min_price:\s*([\d\.]+)').firstMatch(raw);
    if (minMatch != null) return minMatch.group(1)!;

    // استخراج أي رقم كحل أخير
    final digitMatch = RegExp(r'(\d+)').firstMatch(raw);
    return digitMatch?.group(0) ?? '';
  }

  // --- Image Helpers ---
  Future<String> _prepareImageForUpload(String originalPath) async {
    final nameLower = originalPath.split(Platform.pathSeparator).last.toLowerCase();
    final isAllowed = _allowedImageExt.any((ext) => nameLower.endsWith(ext));
    if (!isAllowed) {
      throw Exception('نوع الملف غير مدعوم. المسموح: JPEG/PNG/WebP/GIF/BMP');
    }

    final file = File(originalPath);
    final origSize = await file.length();
    if (origSize <= 1024 * 1024 * 2 && nameLower.endsWith('.jpg')) {
      return originalPath;
    }

    final tmpDir = await getTemporaryDirectory();
    final outPath = '${tmpDir.path}/upload_${DateTime.now().millisecondsSinceEpoch}.jpg';

    Uint8List? compressed = await FlutterImageCompress.compressWithFile(
      originalPath,
      format: CompressFormat.jpeg,
      quality: 80,
      minWidth: 1280,
      minHeight: 1280,
      keepExif: false,
    );

    if (compressed == null || compressed.isEmpty) {
      return originalPath;
    }

    final outFile = File(outPath);
    await outFile.writeAsBytes(compressed, flush: true);

    final newSize = await outFile.length();
    if (newSize > _maxBytes) {
      Uint8List? compressed2 = await FlutterImageCompress.compressWithFile(
        originalPath,
        format: CompressFormat.jpeg,
        quality: 65,
        minWidth: 1280,
        minHeight: 1280,
        keepExif: false,
      );
      if (compressed2 != null && compressed2.isNotEmpty) {
        await outFile.writeAsBytes(compressed2, flush: true);
      }
    }

    return outFile.path;
  }

  // --- Automation Logic ---
  Future<void> _pickImageForAi(BuildContext context) async {
    try {
      final x = await _picker.pickImage(source: ImageSource.gallery);
      if (x == null) return;

      final readyPath = await _prepareImageForUpload(x.path);

      final localStorage = LocalStorageService();
      final userId = await localStorage.getUserId();
      if (userId == null) {
        _showSnack('User not logged in', isError: true);
        return;
      }

      setState(() {
        _currentMode = PageMode.aiReview;
      });

      context.read<AutomationCubit>().generateDraft(int.parse(userId), readyPath);
    } catch (e) {
      _showSnack('Error picking image: $e', isError: true);
    }
  }

  // زر "Edit & Review" - الجسر بين AI و Manual
  void _transferAiDataToManual(AiDraftModel draft) {
    setState(() {
      _currentMode = PageMode.manual;
      // تعبئة البيانات تلقائياً
      _descriptionController.text = draft.problemDescription;

      _selectedServiceType = draft.serviceType;

      // تعبئة السعر باستخدام الدالة الذكية الجديدة
      if (draft.budgetEstimate.isNotEmpty) {
        final price = _extractSinglePriceForField(draft.budgetEstimate);
        if (price.isNotEmpty) {
          _fixedPriceController.text = price;
          _budgetType = 'fixed_price';
        }
      }

      // إضافة التفاصيل الإضافية للملاحظات
      String extraInfo = "";
      if (draft.riskLevel.isNotEmpty) extraInfo += "Risk Level: ${draft.riskLevel}\n";
      // إضافة الوقت الأصلي للملاحظات كمرجع
      if (draft.recommendedTime.isNotEmpty) extraInfo += "AI Recommended Time: ${_formatRecommendedTime(draft.recommendedTime)}\n";
      if (draft.extraDetails.isNotEmpty) extraInfo += "Details: ${draft.extraDetails.toString()}";

      if (extraInfo.isNotEmpty) {
        _additionalInfoController.text = extraInfo;
      }
    });
  }

  // --- Manual Logic ---
  Future<void> _pickProblemImage() async {
    try {
      final x = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 95);
      if (x == null) return;

      setState(() {
        _problemImagePath = x.path;
        _uploadReadyImagePath = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم اختيار الصورة. اضغط زر ✨ لتوليد الوصف.')),
      );
    } catch (e) {
      _showSnack('تعذر اختيار الصورة: $e', isError: true);
    }
  }

  Future<void> _generateDescriptionManual(BuildContext genCtx) async {
    final localStorage = LocalStorageService();
    final userId = await localStorage.getUserId();
    if (userId == null) {
      _showSnack('❌ User not logged in. Please login again.', isError: true);
      return;
    }
    final customerId = int.parse(userId);

    final path = _problemImagePath;
    if (path == null) {
      _showSnack('يرجى اختيار صورة للمشكلة أولاً.', isError: true);
      return;
    }

    try {
      final prepared = await _prepareImageForUpload(path);
      setState(() => _uploadReadyImagePath = prepared);

      final uploadSize = await File(prepared).length();
      if (uploadSize > _maxBytes) {
        _showSnack('حجم الصورة بعد التحضير ما يزال أكبر من 10MB. اختر صورة أصغر.', isError: true);
        return;
      }
    } catch (e) {
      _showSnack(e.toString(), isError: true);
      return;
    }

    genCtx.read<DescriptionGenCubit>().generate(
      customerId: customerId,
      imagePath: _uploadReadyImagePath!,
    );
  }

  Future<void> _submitFormManual() async {
    if (_scheduleType == 'specific') {
      if (_preferredDateController.text.isEmpty || _preferredTimeController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select both date and time')),
        );
        return;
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

    cubit.createNewRequest(
      customerId: int.parse(userId),
      serviceType: _selectedServiceType!,
      city: _selectedCity ?? 'Damascus',
      region: _selectedRegion ?? 'Old Damascus',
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

  void _nextStep() {
    if (_formKey.currentState!.validate()) {
      if (_currentStep == 0 && _selectedServiceType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a service before continuing')),
        );
        return;
      }
      setState(() {
        if (_currentStep < 3) _currentStep++;
      });
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      setState(() => _currentMode = PageMode.selection);
    }
  }

  // --- Main Build ---
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ServicesCubit>(
          create: (context) {
            final servicesRepository = context.read<ServicesRepository>();
            return ServicesCubit(
              getServicesUseCase: GetServicesUseCase(servicesRepository),
            )..fetchServices();
          },
        ),
        BlocProvider<DescriptionGenCubit>(
          create: (context) =>
              DescriptionGenCubit(context.read<GenerateDescriptionUseCase>()),
        ),
        BlocProvider<AutomationCubit>(
          create: (context) => AutomationCubit(
            generateUseCase: context.read<GenerateAiDraftUseCase>(),
            acceptUseCase: context.read<AcceptAiDraftUseCase>(),
          ),
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const NavBar(isTablet: false),
              Expanded(
                child: Builder(
                  builder: (ctx) {
                    return BlocListener<AutomationCubit, AutomationState>(
                      listener: (context, state) {
                        if (state is AutomationSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Request Created Successfully via AI! 🚀')),
                          );
                          Navigator.pop(context);
                        } else if (state is AutomationError) {
                          _showSnack(state.message, isError: true);
                        }
                      },
                      child: _buildBodyContent(ctx),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBodyContent(BuildContext context) {
    switch (_currentMode) {
      case PageMode.selection:
        return _buildSelectionMode(context);
      case PageMode.aiReview:
        return _buildAiReviewMode(context);
      case PageMode.manual:
        return _buildManualMode(context);
    }
  }

  // 1. Selection Screen
  Widget _buildSelectionMode(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'How would you like to create your request?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: _buildChoiceCard(
                  context,
                  title: 'AI Assistant',
                  desc: 'Upload a photo and let AI help you create your request',
                  icon: Icons.smart_toy,
                  color: const Color(0xFF6C75FF),
                  isRecommended: true,
                  onTap: () => _pickImageForAi(context),
                )),
                const SizedBox(width: 16),
                Expanded(child: _buildChoiceCard(
                  context,
                  title: 'Manual Entry',
                  desc: 'Fill out the form yourself step by step',
                  icon: Icons.edit_note,
                  color: Colors.orange,
                  onTap: () => setState(() => _currentMode = PageMode.manual),
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChoiceCard(BuildContext context, {
    required String title, required String desc, required IconData icon, required Color color, required VoidCallback onTap, bool isRecommended = false
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(desc, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            if (isRecommended) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
                child: const Text('Recommended', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ]
          ],
        ),
      ),
    );
  }

  // 2. AI Review Screen
  Widget _buildAiReviewMode(BuildContext context) {
    return BlocBuilder<AutomationCubit, AutomationState>(
      builder: (context, state) {
        if (state is AutomationLoading) {
          return const Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Analyzing your image... 🤖'),
            ],
          ));
        } else if (state is AutomationDraftLoaded) {
          final draft = state.draft;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C75FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                      SizedBox(height: 8),
                      Text('AI-Generated Draft', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('Review the details below', style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildInfoTile('Service Type', draft.serviceType),
                _buildInfoTile('Description', draft.problemDescription),
                _buildInfoTile('Risk Level', draft.riskLevel, color: draft.riskLevel == 'HIGH' ? Colors.red : Colors.green),

                // ✅ استخدام دوال التنسيق الجديدة هنا
                _buildInfoTile('Budget Range', _formatBudgetRange(draft.budgetEstimate)),
                _buildInfoTile('Recommended Time', _formatRecommendedTime(draft.recommendedTime)),

                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => _currentMode = PageMode.selection),
                        child: const Text('Start Over'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
                        onPressed: () => _transferAiDataToManual(draft),
                        child: const Text('Edit & Review'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C75FF), foregroundColor: Colors.white),
                  onPressed: () async {
                    final userId = await LocalStorageService().getUserId();
                    if (userId != null) {
                      context.read<AutomationCubit>().acceptDraft(int.parse(userId), draft, state.imagePath);
                    }
                  },
                  child: const Text('Submit Request'),
                ),
              ],
            ),
          );
        } else if (state is AutomationError) {
          return Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(state.message, textAlign: TextAlign.center),
              TextButton(onPressed: () => setState(() => _currentMode = PageMode.selection), child: const Text('Try Again'))
            ],
          ));
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildInfoTile(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
            child: Text(value, style: TextStyle(fontSize: 16, color: color ?? Colors.black87)),
          ),
        ],
      ),
    );
  }

  // 3. Manual Mode
  Widget _buildManualMode(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => setState(() => _currentMode = PageMode.selection)),
              const Text('Create Request', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        _buildProgressBar(),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: MultiBlocListener(
                listeners: [
                  BlocListener<NewRequestCubit, NewRequestState>(
                    listener: (context, state) {
                      if (state is NewRequestSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Request created successfully!')),
                        );
                        Navigator.of(context).pop();
                      } else if (state is NewRequestError) {
                        _showSnack(state.message, isError: true);
                      }
                    },
                  ),
                  BlocListener<DescriptionGenCubit, DescriptionGenState>(
                    listener: (context, state) {
                      if (state is DescriptionGenSuccess) {
                        _descriptionController.text = state.description;
                        setState(() {});
                        if (state.warning != null && state.warning!.trim().isNotEmpty) {
                          _showSnack(state.warning!);
                        } else {
                          _showSnack('تم توليد وصف المشكلة بنجاح ✅');
                        }
                      } else if (state is DescriptionGenError) {
                        _showSnack(state.message, isError: true);
                      }
                    },
                  ),
                ],
                child: _buildCurrentStepWithCtx(context),
              ),
            ),
          ),
        ),
        _buildNavigationButtons(),
      ],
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

  Widget _buildCurrentStepWithCtx(BuildContext genCtx) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          if (_currentStep == 0) _buildStep1WithCtx(genCtx),
          if (_currentStep == 1) _buildStep2(),
          if (_currentStep == 2) _buildStep3(),
          if (_currentStep == 3) _buildStep4(),
        ],
      ),
    );
  }

  Widget _buildStep1WithCtx(BuildContext genCtx) {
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

        BlocBuilder<DescriptionGenCubit, DescriptionGenState>(
          builder: (context, state) {
            final loading = state is DescriptionGenLoading;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: const OutlineInputBorder(),
                    suffixIcon: (_descriptionController.text.isEmpty)
                        ? SizedBox(
                      width: 96,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            tooltip: _problemImagePath == null ? 'اختر صورة' : 'تغيير الصورة',
                            onPressed: loading ? null : _pickProblemImage,
                            icon: const Icon(Icons.image),
                          ),
                          IconButton(
                            tooltip: 'توليد الوصف',
                            onPressed: (loading || _problemImagePath == null)
                                ? null
                                : () => _generateDescriptionManual(genCtx),
                            icon: loading
                                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                                : const Icon(Icons.auto_awesome),
                          ),
                        ],
                      ),
                    )
                        : null,
                  ),
                  maxLines: 4,
                  validator: (value) => value!.isEmpty ? 'Please describe your request' : null,
                ),

                if (_problemImagePath != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.image, size: 18),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'تم اختيار الصورة: ${_problemImagePath!.split(Platform.pathSeparator).last}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(_problemImagePath!),
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 140,
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Text('تعذر عرض معاينة الصورة'),
                      ),
                    ),
                  ),

                  if (_uploadReadyImagePath != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'سيتم رفع نسخة مضغوطة: ${_uploadReadyImagePath!.split(Platform.pathSeparator).last}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ],

                if (loading) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.blueGrey.withOpacity(0.06),
                    ),
                    child: Row(
                      children: const [
                        SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                        SizedBox(width: 10),
                        Expanded(child: Text('جاري رفع الصورة وتحليلها...')),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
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
          onChanged: (value) => setState(() => _selectedRegion = value),
          validator: (value) => value == null ? 'Please select a region' : null,
        ),
      ],
    );
  }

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
                onTap: () => setState(() => _selectedServiceType = service.name),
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
          onChanged: (value) => setState(() => _scheduleType = value!),
        ),
        RadioListTile<String>(
          title: const Text('Flexible Schedule'),
          value: 'flexible',
          groupValue: _scheduleType,
          onChanged: (value) => setState(() => _scheduleType = value!),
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
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                  child: child!,
                ),
              );
              if (time != null) {
                final hour = time.hour.toString().padLeft(2, '0');
                final minute = time.minute.toString().padLeft(2, '0');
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
          onChanged: (value) => setState(() => _budgetType = value!),
        ),
        RadioListTile<String>(
          title: const Text('Hourly Rate'),
          value: 'hourly_rate',
          groupValue: _budgetType,
          onChanged: (value) => setState(() => _budgetType = value!),
        ),
        const SizedBox(height: 16),
        if (_budgetType == 'fixed_price')
          TextFormField(
            controller: _fixedPriceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Fixed Price Offer', border: OutlineInputBorder()),
            validator: (value) => value == null || value.isEmpty || double.tryParse(value) == null ? 'Please enter a valid price' : null,
          ),
        if (_budgetType == 'hourly_rate')
          TextFormField(
            controller: _hourlyRateController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Hourly Rate Offer', border: OutlineInputBorder()),
            validator: (value) => value == null || value.isEmpty || double.tryParse(value) == null ? 'Please enter a valid rate' : null,
          ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Step 4: Review your Request', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildReviewItem('Service Type', _selectedServiceType!),
        _buildReviewItem('Description', _descriptionController.text),
        if (_additionalInfoController.text.isNotEmpty) _buildReviewItem('Additional Info', _additionalInfoController.text),
        _buildReviewItem('City', _selectedCity!),
        _buildReviewItem('Region', _selectedRegion!),
        _buildReviewItem('Schedule Type', _scheduleType == 'specific' ? 'Specific Date' : 'Flexible Schedule'),
        if (_scheduleType == 'specific') ...[
          _buildReviewItem('Preferred Date', _preferredDateController.text),
          _buildReviewItem('Preferred Time', _preferredTimeController.text),
        ],
        if (_scheduleType == 'flexible' && _flexibleDays.isNotEmpty)
          _buildReviewItem('Flexible Days', _flexibleDays.join(', ')),
        _buildReviewItem('Budget Type', _budgetType == 'fixed_price' ? 'Fixed Price' : 'Hourly Rate'),
        if (_budgetType == 'fixed_price') _buildReviewItem('Fixed Price Offer', '${_fixedPriceController.text}'),
        if (_budgetType == 'hourly_rate') _buildReviewItem('Hourly Rate Offer', '${_hourlyRateController.text}'),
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
          // زر العودة: إما للخطوة السابقة أو لوضع الاختيار
          ElevatedButton(onPressed: _previousStep, child: const Text('Back')),
          const Spacer(),
          if (_currentStep < 3)
            ElevatedButton(onPressed: _nextStep, child: const Text('Continue')),
          if (_currentStep == 3)
            BlocBuilder<NewRequestCubit, NewRequestState>(
              builder: (context, state) {
                if (state is NewRequestLoading) return const CircularProgressIndicator();
                return ElevatedButton(onPressed: _submitFormManual, child: const Text('Send Request'));
              },
            ),
        ],
      ),
    );
  }
}