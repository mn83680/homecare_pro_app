import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../requests_with_offers/data/datasources/offers_remote_data_source.dart';
import '../../domain/entities/service_request.dart';
import '../../../Details_requests/presentation/pages/service_request_details_page.dart';

import '../../../requests_with_offers/presentation/pages/offers_page.dart';
import '../../../requests_with_offers/cubit/offers_cubit.dart';
import '../../../requests_with_offers/domain/usecases/get_offers_for_request.dart';
import '../../../requests_with_offers/domain/usecases/accept_offer_usecase.dart'; // ✅ استيراد UseCase القبول
import '../../../requests_with_offers/data/repositories/offers_repository_impl.dart';
import '../../../../../core/ApiClient.dart';

class ServiceRequestCard extends StatelessWidget {
  final ServiceRequest request;
  final int offersCount;

  const ServiceRequestCard({
    super.key,
    required this.request,
    this.offersCount = 0,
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
            // --- عنوان الخدمة ---
            Text(
              request.serviceType,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // --- الموقع ---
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

            // --- الجدول الزمني ---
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

            // --- الحالة والمعرف ---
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
                        request.status, // استخدام الحالة القادمة من الباك إند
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

            // --- الأزرار ---
            Row(
              children: [
                // ✅ زر العروض: يقوم بتهيئة الكيوبت وحقن التبعيات اللازمة (بما في ذلك acceptOfferUseCase)
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            // 1. إنشاء عميل الشبكة
                            final dio = ApiClient.create();

                            // 2. إنشاء المستودع (Repository)
                            final offersRepository = OffersRepositoryImpl(
                              remoteDataSource: OffersRemoteDataSourceImpl(dio: dio),
                            );

                            // 3. توفير الكيوبت مع جميع حالات الاستخدام المطلوبة
                            return BlocProvider(
                              create: (context) => OffersCubit(
                                getOffersForRequest: GetOffersForRequest(offersRepository),
                                acceptOfferUseCase: AcceptOfferUseCase(offersRepository), // ✅ الحقن هنا
                              ),
                              child: OffersPage(requestId: request.id),
                            );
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
                    icon: const Icon(Icons.local_offer_outlined, color: Color(0xFF6A5AE0)),
                    label: Text(
                      '$offersCount Offers',
                      style: const TextStyle(color: Color(0xFF6A5AE0)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // ✅ زر التفاصيل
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