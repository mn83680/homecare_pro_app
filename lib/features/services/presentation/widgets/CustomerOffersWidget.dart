import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/service_offers/service_offers_cubit.dart';
import '../../cubits/service_offers/service_offers_state.dart';

class CustomerOffersWidget extends StatefulWidget {
  const CustomerOffersWidget({Key? key}) : super(key: key);

  @override
  State<CustomerOffersWidget> createState() => _CustomerOffersWidgetState();
}

class _CustomerOffersWidgetState extends State<CustomerOffersWidget> {
  @override
  void initState() {
    super.initState();
    // ✅ جلب عروض المستخدم مرة واحدة فقط
    context.read<ServiceOffersCubit>().fetchAllOffers();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceOffersCubit, ServiceOffersState>(
      builder: (context, state) {
        if (state is ServiceOffersLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ServiceOffersLoaded) {
          if (state.offers.isEmpty) {
            return const Center(child: Text('لا توجد عروض متاحة حالياً.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.offers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final offer = state.offers[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'الخدمة: ${offer.serviceType}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('💰 السعر: ${offer.price} ر.س'),
                      Text('📌 الحالة: ${offer.status}'),
                      Text(
                        '📅 التاريخ المتاح: ${offer.availableDate?.toLocal().toString().split(' ')[0] ?? 'غير محدد'}',
                      ),
                      Text(
                        '⏰ الوقت المتاح: ${offer.availableTime ?? 'غير محدد'}',
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                // ✅ منطق القبول يضاف هنا
                              },
                              child: const Text('قبول العرض'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                // ✅ منطق الرفض يضاف هنا
                              },
                              child: const Text('رفض العرض'),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is ServiceOffersError) {
          return Center(
            child: Text(
              'حدث خطأ: ${state.message}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
