import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/service_requests/service_requests_cubit.dart';
import '../../cubits/service_requests/service_requests_state.dart';
import '../../data/models/service_request.dart';

// --- الويدجت الرئيسية لعرض القائمة ---
class ServiceRequestsWidget extends StatelessWidget {
  final int userId;

  const ServiceRequestsWidget({super.key, required this.userId});

  // دالة لفتح نموذج إنشاء الطلب في شاشة سفلية (Modal Bottom Sheet)
  void _showCreateRequestForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // للسماح للنموذج بأخذ مساحة أكبر عند ظهور لوحة المفاتيح
      builder: (_) {
        // نستخدم BlocProvider.value لتمرير الـ Cubit الحالي للنموذج
        return BlocProvider.value(
          value: BlocProvider.of<ServiceRequestsCubit>(context),
          child: CreateServiceRequestForm(userId: userId),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. ترويسة الصفحة
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'قائمة طلباتك',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              FilledButton.icon(
                onPressed: () => _showCreateRequestForm(context),
                icon: const Icon(Icons.add),
                label: const Text('طلب جديد'),
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // 2. قائمة الطلبات
        Expanded(
          // استخدام BlocListener للاستجابة للأحداث (مثل عرض SnackBar) دون إعادة بناء الواجهة
          child: BlocListener<ServiceRequestsCubit, ServiceRequestsState>(
            listener: (context, state) {
              if (state is ServiceRequestCreationSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم إنشاء الطلب بنجاح!'),
                    backgroundColor: Colors.green,
                  ),
                );
                // إعادة تحميل القائمة بعد النجاح
                context.read<ServiceRequestsCubit>().fetchServiceRequests();
              } 
            },
            // استخدام BlocBuilder لإعادة بناء الواجهة عند تغير حالة القائمة
            child: BlocBuilder<ServiceRequestsCubit, ServiceRequestsState>(
              builder: (context, state) {
                if (state is ServiceRequestsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ServiceRequestsLoaded && state.requests.isNotEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<ServiceRequestsCubit>().fetchServiceRequests();
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.all(8.0),
                      itemCount: state.requests.length,
                      itemBuilder: (context, index) {
                        final request = state.requests[index];
                        return _ServiceRequestCard(request: request);
                      },
                    ),
                  );
                } else if (state is ServiceRequestsError) {
                  return Center(child: Text('حدث خطأ: ${state.message}'));
                } else {
                  return const Center(child: Text('لم تقم بإضافة أي طلبات بعد.'));
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ServiceRequestCreationSuccess {
}

// --- ويدجت منفصلة لنموذج إنشاء طلب جديد ---
class CreateServiceRequestForm extends StatefulWidget {
  final int userId;
  const CreateServiceRequestForm({super.key, required this.userId});

  @override
  State<CreateServiceRequestForm> createState() => _CreateServiceRequestFormState();
}

class _CreateServiceRequestFormState extends State<CreateServiceRequestForm> {
  final _formKey = GlobalKey<FormState>();
  String _serviceType = '';
  String _city = '';
  String _region = '';
  String _description = '';
  String _budgetType = 'hourly';
  String _scheduleType = 'specific';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // استدعاء دالة الإنشاء في الـ Cubit
      context.read<ServiceRequestsCubit>().createServiceRequest(
        customerId: widget.userId,
        serviceType: _serviceType,
        city: _city,
        region: _region,
        description: _description,
        budgetType: _budgetType,
        scheduleType: _scheduleType,
      );
      // إغلاق النموذج بعد الضغط على إنشاء
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // إضافة padding لتجنب تداخل الواجهة مع عناصر النظام (مثل شريط التنقل السفلي)
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('إنشاء طلب خدمة جديد', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'نوع الخدمة *', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'هذا الحقل مطلوب' : null,
                onSaved: (value) => _serviceType = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'المدينة *', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'هذا الحقل مطلوب' : null,
                onSaved: (value) => _city = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'المنطقة *', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'هذا الحقل مطلوب' : null,
                onSaved: (value) => _region = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'الوصف *', border: OutlineInputBorder()),
                maxLines: 3,
                validator: (value) => value == null || value.isEmpty ? 'هذا الحقل مطلوب' : null,
                onSaved: (value) => _description = value!,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'نوع الميزانية *', border: OutlineInputBorder()),
                      value: _budgetType,
                      items: const [
                        DropdownMenuItem(value: 'hourly', child: Text('ساعية')),
                        DropdownMenuItem(value: 'fixed', child: Text('ثابتة')),
                      ],
                      onChanged: (value) => setState(() => _budgetType = value!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'الجدول الزمني *', border: OutlineInputBorder()),
                      value: _scheduleType,
                      items: const [
                        DropdownMenuItem(value: 'specific', child: Text('محدد')),
                        DropdownMenuItem(value: 'flexible', child: Text('مرن')),
                      ],
                      onChanged: (value) => setState(() => _scheduleType = value!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('إلغاء'),
                  ),
                  const SizedBox(width: 8),
                  // استخدام BlocBuilder لعرض مؤشر تحميل على الزر عند الإنشاء
                  BlocBuilder<ServiceRequestsCubit, ServiceRequestsState>(
                    builder: (context, state) {
                      final isLoading = null ;
                      return FilledButton(
                        onPressed: isLoading ? null : _submitForm, // تعطيل الزر أثناء التحميل
                        child: isLoading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('إنشاء'),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}


// --- تصميم محسن لكارت الطلب ---
class _ServiceRequestCard extends StatelessWidget {
  final ServiceRequest_Services request;

  const _ServiceRequestCard({required this.request});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell( // لجعل الكرت كله قابل للضغط
        onTap: () {
          // الانتقال لصفحة التفاصيل عند الضغط



        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.work_outline, color: Theme.of(context).primaryColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      request.serviceType,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  _StatusChip(status: request.status),
                ],
              ),
              const Divider(height: 20),
              Text(
                request.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('${request.city} - ${request.region}'),
                  const Spacer(),
                  if (request.createdAt != null) ...[
                    const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(request.createdAt!.toLocal().toString().split(' ')[0]),
                  ]
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ويدجت صغيرة لعرض حالة الطلب بشكل أنيق
class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  Color _getStatusColor() {
    switch (status) {
      case 'pending': return Colors.orange;
      case 'accepted': return Colors.green;
      case 'completed': return Colors.blue;
      case 'cancelled': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _getStatusColor().withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status, // يمكنك ترجمتها هنا إذا أردت
        style: TextStyle(
          color: _getStatusColor(),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}


// --- صفحة تفاصيل الطلب (لم تتغير) ---
// ... يمكنك إبقاء صفحة التفاصيل كما هي أو تحسينها بنفس الأسلوب ...
// ServiceRequestDetailPage code goes here