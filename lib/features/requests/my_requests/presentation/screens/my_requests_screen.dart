// lib/features/requests/my_requests/presentation/pages/my_requests_screen.dart

// ... (بقية الاستيرادات)
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Home/widgets/footer_widget.dart';
import '../../../../Home/widgets/nav_bar_widget.dart';
import '../../cubit/my_requests_cubit.dart';
import '../../cubit/my_requests_state.dart';
import '../../data/datasources/service_request_remote_data_source.dart';
import '../../data/repositories/service_request_repository_impl.dart';
import '../../domain/usecases/get_my_service_requests.dart';
import '../widgets/service_request_card.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ... (بقية كود الصفحة)
    return BlocProvider(
      create: (context) => MyRequestsCubit(
        getMyServiceRequests: GetMyServiceRequests(
          ServiceRequestRepositoryImpl(
            remoteDataSource: ServiceRequestRemoteDataSourceImpl(),
          ),
        ),
      )..fetchMyRequests(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F5F7),
        body: SafeArea(
          child: Column(
            children: [
              NavBar(isTablet: MediaQuery.of(context).size.width >= 600),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildContent(context),
                      const FooterSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    // ... (بقية كود _buildContent)
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 32.0),
      constraints: const BoxConstraints(maxWidth: 1000),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('My Requests',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, color: Colors.white),
                label:
                const Text('New Request', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A5AE0),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('My Service Requests',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search by service, address, or ID...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: const ExpansionTile(
              shape: Border(), // لإزالة الخطوط عند الفتح
              leading: Icon(Icons.filter_list),
              title: Text('Filters'),
              children: [
                Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Filter options go here...')),
              ],
            ),
          ),
          const SizedBox(height: 24),
          BlocBuilder<MyRequestsCubit, MyRequestsState>(
            builder: (context, state) {
              if (state is MyRequestsLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is MyRequestsLoaded) {
                if (state.requests.isEmpty) {
                  return const Center(
                      child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 40.0),
                          child: Text('No service requests found.')));
                }
                return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: state.requests.length,
                  itemBuilder: (context, index) {
                    final request = state.requests[index];
                    // ✅ تمرير عدد العروض إلى البطاقة
                    return ServiceRequestCard(
                      request: request,
                      // ✅ افترض أن offersCount موجود في كائن الطلب
                      offersCount: request.offersCount,
                    );
                  },
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                );
              }
              if (state is MyRequestsError) {
                return Center(child: Text('Error: ${state.message}'));
              }
              return const SizedBox.shrink();
            },
          ),
          const SizedBox(height: 40),
          _buildHelpSection(),
        ],
      ),
    );
  }

  Widget _buildHelpSection() {
    // ... (كود _buildHelpSection)
    return Container(
      padding: const EdgeInsets.all(24),
      decoration:
      BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: const Column(
        children: [
          Text('Need help with your requests?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text(
            'Our customer support team is available to assist you with any questions or concerns about your service requests.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.call, color: Color(0xFF6A5AE0)),
              SizedBox(width: 8),
              Text('(800) 555-1234',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6A5AE0))),
            ],
          )
        ],
      ),
    );
  }
}