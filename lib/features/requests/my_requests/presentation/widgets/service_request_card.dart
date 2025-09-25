import 'package:flutter/material.dart';
import '../../domain/entities/service_request.dart';
import '../../../Details_requests/presentation/pages/service_request_details_page.dart';
import '../../../requests_with_offers/presentation/pages/offers_page.dart'; // ✅ استيراد الصفحة الجديدة

class ServiceRequestCard extends StatelessWidget {
  final ServiceRequest request;
  final int offersCount; // ✅ أضف هذا المتغير الجديد

  const ServiceRequestCard({
    super.key,
    required this.request,
    this.offersCount = 0, // ✅ قيمة افتراضية
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              request.serviceType,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // ... (بقية كود البطاقة)
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.grey, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${request.region ?? 'N/A'}, ${request.city ?? 'N/A'}',
                    style: const TextStyle(color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.grey, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Flexible Schedule'),
                      Text(
                        request.flexibleScheduleDays.isNotEmpty
                            ? request.flexibleScheduleDays.join(', ')
                            : 'Not specified',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // ✅ قسم حالة الطلب
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.pending_actions, color: Colors.orange.shade800, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Pending',
                        style: TextStyle(
                          color: Colors.orange.shade800,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'ID: ${request.id}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const Divider(height: 32),
            // ✅ قسم الأزرار
            Row(
              children: [
                // ✅ زر عرض العروض الجديدة
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => OffersPage(requestId: request.id),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.local_offer_outlined, color: Color(0xFF6A5AE0)),
                    label: Text(
                      '$offersCount Offers', // ✅ عرض عدد العروض
                      style: const TextStyle(color: Color(0xFF6A5AE0)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // ✅ زر عرض التفاصيل
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return ServiceRequestDetailsPage(requestId: request.id);
                          },
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('View Details'),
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