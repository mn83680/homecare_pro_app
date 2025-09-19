import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/service_requests/service_requests_cubit.dart';
import '../cubits/service_requests/service_requests_state.dart';
import '../services/api_service.dart';
import 'package:dio/dio.dart';

class ServiceRequestsPage extends StatelessWidget {
  const ServiceRequestsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ننشئ Cubit هنا (أو يمكن إنشاؤه في مستوى أعلى باستخدام BlocProvider)
    return BlocProvider(
      create: (context) => ServiceRequestsCubit(ApiService(Dio())),
      child: const _ServiceRequestsView(),
    );
  }
}

class _ServiceRequestsView extends StatelessWidget {
  const _ServiceRequestsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // نطلب من Cubit جلب البيانات عند بناء الواجهة
    context.read<ServiceRequestsCubit>().fetchServiceRequests();

    return Scaffold(
      appBar: AppBar(title: const Text('طلبات الخدمة')),
      body: BlocBuilder<ServiceRequestsCubit, ServiceRequestsState>(
        builder: (context, state) {
          if (state is ServiceRequestsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ServiceRequestsLoaded) {
            return ListView.builder(
              itemCount: state.requests.length,
              itemBuilder: (context, index) {
                final request = state.requests[index];
                return ListTile(
                  title: Text(request.serviceType),
                  subtitle: Text(request.description),
                  trailing: Text(request.status),
                );
              },
            );
          } else if (state is ServiceRequestsError) {
            return Center(child: Text('خطأ: ${state.message}'));
          } else {
            return const Center(child: Text('ابدأ بتحميل البيانات...'));
          }
        },
      ),
    );
  }
}