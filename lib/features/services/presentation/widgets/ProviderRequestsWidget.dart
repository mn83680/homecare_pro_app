import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/service_requests/service_requests_cubit.dart';
import '../../cubits/service_requests/service_requests_state.dart';

class ProviderRequestsWidget extends StatefulWidget {
  final int providerId;
  const ProviderRequestsWidget({Key? key, required this.providerId})
      : super(key: key);

  @override
  State<ProviderRequestsWidget> createState() => _ProviderRequestsWidgetState();
}

class _ProviderRequestsWidgetState extends State<ProviderRequestsWidget> {
  String _selectedServiceType = "all"; // ✅ بدل null لقيمة افتراضية

  @override
  void initState() {
    super.initState();
    // ✅ جلب الطلبات الخاصة بمقدم الخدمة مرة واحدة فقط
    context.read<ServiceRequestsCubit>().fetchServiceRequestById(widget.providerId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ✅ فلترة حسب نوع الخدمة
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: DropdownButtonFormField<String>(
            value: _selectedServiceType,
            decoration: const InputDecoration(
              labelText: 'نوع الخدمة',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: "all", child: Text('الكل')),
              DropdownMenuItem(value: "تنظيف", child: Text('تنظيف')),
              DropdownMenuItem(value: "صيانة", child: Text('صيانة')),
              DropdownMenuItem(value: "أخرى", child: Text('أخرى')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedServiceType = value!;
              });
            },
          ),
        ),
        // ✅ عرض الطلبات
        Expanded(
          child: BlocBuilder<ServiceRequestsCubit, ServiceRequestsState>(
            builder: (context, state) {
              if (state is ServiceRequestsLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ServiceRequestsLoaded) {
                var requests = state.requests;

                // فلترة حسب نوع الخدمة
                if (_selectedServiceType != "all") {
                  requests = requests
                      .where((r) => r.serviceType == _selectedServiceType)
                      .toList();
                }

                if (requests.isEmpty) {
                  return const Center(child: Text('لا توجد طلبات.'));
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: requests.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final request = requests[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'الخدمة: ${request.serviceType}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text('📅 التاريخ: ${request.date ?? 'غير محدد'}'),
                            Text('⏰ الوقت: ${request.time ?? 'غير محدد'}'),
                            Text('📍 الموقع: ${request.location ?? 'غير محدد'}'),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () {
                                  // ✅ منطق تقديم عرض يضاف هنا
                                },
                                icon: const Icon(Icons.send),
                                label: const Text('تقديم عرض'),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                );
              } else if (state is ServiceRequestsError) {
                return Center(
                  child: Text(
                    'خطأ: ${state.message}',
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ],
    );
  }
}
