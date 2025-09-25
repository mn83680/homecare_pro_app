// lib/features/requests/requests_with_offers/presentation/pages/offers_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/offers_cubit.dart';
import '../../cubit/offers_state.dart';
import '../widgets/offer_card.dart'; // سنقوم بإنشاء هذا الملف لاحقاً

class OffersPage extends StatefulWidget {
  final int requestId;

  const OffersPage({super.key, required this.requestId});

  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {
  @override
  void initState() {
    super.initState();
    // ✅ عند فتح الصفحة، قم بطلب العروض باستخدام OffersCubit
    context.read<OffersCubit>().fetchOffers(widget.requestId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers for this Request'),
      ),
      body: BlocBuilder<OffersCubit, OffersState>(
        builder: (context, state) {
          if (state is OffersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is OffersLoaded) {
            if (state.offers.isEmpty) {
              return const Center(child: Text('No offers available for this request.'));
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16.0),
              itemCount: state.offers.length,
              itemBuilder: (context, index) {
                final offer = state.offers[index];
                return OfferCard(offer: offer); // ✅ استخدام الويدجت الجديدة
              },
              separatorBuilder: (context, index) => const SizedBox(height: 16),
            );
          } else if (state is OffersError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}