// lib/features/requests/Details_requests/presentation/cubit/request_details_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
// ✅ يجب استيراد dartZ لاستخدام Either و fold
import 'package:dartz/dartz.dart';
import '../../../../core/errors/Failure.dart';
import '../domain/usecase/get_service_request_details.dart';
import 'RequestDetailsState.dart';
class RequestDetailsCubit extends Cubit<RequestDetailsState> {
  final GetServiceRequestDetails getServiceRequestDetails;

  RequestDetailsCubit({required this.getServiceRequestDetails})
      : super(RequestDetailsInitial());

  Future<void> fetchRequestDetails(int requestId) async {
    emit(RequestDetailsLoading());

    // ✅ الحل: استدعاء الـ Use Case واستخدام دالة `fold` على النتيجة
    final result = await getServiceRequestDetails(requestId);

    result.fold(
      // حالة الفشل (Left)
          (Failure failure) {
        emit(RequestDetailsError('Error: Failed to fetch request details.'));
      },
      // حالة النجاح (Right)
          (requestDetails) {
        emit(RequestDetailsLoaded(requestDetails));
      },
    );
  }
}