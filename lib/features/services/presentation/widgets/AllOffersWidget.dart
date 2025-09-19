import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/service_offers/service_offers_cubit.dart';
import '../../cubits/service_offers/service_offers_state.dart';

class AllOffersWidget extends StatelessWidget {
  const AllOffersWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ✅ جلب العروض مرة واحدة فقط عند بناء الواجهة
    context.read<ServiceOffersCubit>().fetchAllOffers();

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
            shrinkWrap: true,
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
                      // ✅ اسم العرض
                      Text(
                        offer.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ✅ الوصف
                      Text(
                        'offer.description',
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 12),

                      // ✅ السعر والتاريخ
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "💲 ${offer.price} ل.س",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "📅 ${offer.date ?? 'غير محدد'}",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // ✅ زر قبول العرض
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
                            // منطق قبول العرض لاحقاً
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('تم قبول العرض (تجريبي).'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('قبول العرض'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is ServiceOffersError) {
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
    );
  }
}
