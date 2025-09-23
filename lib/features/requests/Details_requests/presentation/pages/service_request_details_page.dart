// lib/features/requests/Details_requests/presentation/pages/service_request_details_page.dart

import 'package:flutter/material.dart';
import '../../../../Home/widgets/nav_bar_widget.dart';
import '../../cubit/RequestDetailsCubit.dart';
import '../../cubit/RequestDetailsState.dart';
import '../widgets/details_sections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceRequestDetailsPage extends StatefulWidget {
  final int requestId;

  const ServiceRequestDetailsPage({super.key, required this.requestId});

  @override
  State<ServiceRequestDetailsPage> createState() => _ServiceRequestDetailsPageState();
}

class _ServiceRequestDetailsPageState extends State<ServiceRequestDetailsPage> {
  @override
  void initState() {
    super.initState();
    // جلب البيانات عند بدء تشغيل الصفحة
    context.read<RequestDetailsCubit>().fetchRequestDetails(widget.requestId);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            NavBar(isTablet: isTablet),
            Expanded(
              child: BlocBuilder<RequestDetailsCubit, RequestDetailsState>(
                builder: (context, state) {
                  if (state is RequestDetailsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is RequestDetailsLoaded) {
                    // هنا نستخدم الكائن المحمل لعرض التفاصيل
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 32.0),
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 1000),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(context, state.requestDetails.id),
                              const SizedBox(height: 24),
                              ServiceDetailsSection(request: state.requestDetails),
                              const SizedBox(height: 24),
                              PricingDetailsSection(request: state.requestDetails),
                              const SizedBox(height: 24),
                              AdditionalNotesSection(request: state.requestDetails),
                              const SizedBox(height: 24),
                              RequestTimelineSection(),
                              const SizedBox(height: 24),
                              _buildActions(context),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else if (state is RequestDetailsError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int id) {
    // ... (كود الواجهة الذي استخدمته سابقًا)
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Row(
            children: [
              Icon(Icons.arrow_back_ios, size: 16),
              SizedBox(width: 8),
              Text('Back to Requests', style: TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Service Request Details',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text('Request ID: $id', style: const TextStyle(color: Colors.grey)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Submitted',
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    // ... (كود الأزرار الذي استخدمته سابقًا)
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Cancel Request', style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF6A5AE0)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('View All Requests', style: TextStyle(color: Color(0xFF6A5AE0))),
          ),
        ),
      ],
    );
  }
}