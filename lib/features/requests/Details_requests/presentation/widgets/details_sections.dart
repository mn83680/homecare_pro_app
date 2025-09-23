// lib/features/requests/Details_requests/presentation/widgets/details_sections.dart

import 'package:flutter/material.dart';
import '../../domain/entities/service_request_details.dart';

// ويدجت لبناء الأقسام بشكل عام
Widget _buildSection({
  required String title,
  required IconData icon,
  required Widget content,
}) {
  return Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: const Color(0xFFF7F8FC),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE0E2E7)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF6A5AE0)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(height: 1, color: Color(0xFFE0E2E7)),
        const SizedBox(height: 16),
        content,
      ],
    ),
  );
}

// ويدجت لتفاصيل الخدمة
class ServiceDetailsSection extends StatelessWidget {
  final ServiceRequestDetails request;

  const ServiceDetailsSection({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return _buildSection(
      title: 'Service Details',
      icon: Icons.description_outlined,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Service Name', request.serviceType),
          _buildDetailRow('Schedule Type', request.scheduleType),
          if (request.scheduleType == 'flexible') ...[
            _buildDetailRow('Available Days', request.flexibleScheduleDays.join(', ')),
            // ✅ Fix: Use `?? 'N/A'` to handle null values before calling join.
            _buildDetailRow('Preferred Time Slots', request.flexibleTimeSlots?.join(', ') ?? 'N/A'),
          ],
          // ✅ Fix: Check for null on region and city.
          _buildDetailRow('Address', '${request.region ?? 'N/A'}, ${request.city ?? 'N/A'}'),
          // ✅ Fix: Handle nullable `description`.
          _buildDetailRow('Description', request.description ?? 'N/A'),
        ],
      ),
    );
  }

  // ✅ The `value` parameter needs to be nullable to accept optional data.
  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          // ✅ Provide a default value.
          Text(value ?? 'N/A', style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

// ويدجت لتفاصيل التسعير
class PricingDetailsSection extends StatelessWidget {
  final ServiceRequestDetails request;

  const PricingDetailsSection({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return _buildSection(
      title: 'Pricing Details',
      icon: Icons.attach_money_outlined,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Fix: Handle nullable `budgetType`.
          _buildDetailRow('Budget Type', request.budgetType ?? 'N/A'),
          if (request.budgetType == 'hourly') ...[
            _buildDetailRow('Min Rate', request.budgetMinHourly ?? 'N/A'),
            _buildDetailRow('Max Rate', request.budgetMaxHourly ?? 'N/A'),
          ],
          if (request.budgetType == 'fixed') ...[
            _buildDetailRow('Fixed Price', request.fixedPriceOffer ?? 'N/A'),
          ],
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.yellow[100],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.yellow.shade700!),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.yellow.shade700),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'This final amount may vary based on actual service duration and any additional service costs.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ✅ The `value` parameter needs to be nullable to accept optional data.
  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          // ✅ Provide a default value.
          Text(value ?? 'N/A', style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

// ويدجت للملاحظات الإضافية
class AdditionalNotesSection extends StatelessWidget {
  final ServiceRequestDetails request;

  const AdditionalNotesSection({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return _buildSection(
      title: 'Additional Notes',
      icon: Icons.notes_outlined,
      content: _buildDetailRow('', request.additionalInfo ?? 'N/A'),
    );
  }

  // ✅ The `value` parameter needs to be nullable.
  Widget _buildDetailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty)
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          // ✅ Provide a default value.
          Text(value ?? 'N/A', style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

// ويدجت للجدول الزمني للطلب (بما أنه فارغ حاليًا)
class RequestTimelineSection extends StatelessWidget {
  const RequestTimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildSection(
      title: 'Request Timeline',
      icon: Icons.access_time_outlined,
      content: const Text('No timeline available.', style: TextStyle(color: Colors.grey)),
    );
  }
}