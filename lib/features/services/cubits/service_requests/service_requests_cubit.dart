import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'service_requests_state.dart';

class ServiceRequestsCubit extends Cubit<ServiceRequestsState> {
  final ApiService _apiService;

  ServiceRequestsCubit(this._apiService) : super(ServiceRequestsInitial());

  // جلب قائمة الطلبات
  Future<void> fetchServiceRequests() async {
    emit(ServiceRequestsLoading());
    try {
      final requests = await _apiService.getServiceRequests();
      emit(ServiceRequestsLoaded(requests));
    } catch (e) {
      emit(ServiceRequestsError(e.toString()));
    }
  }

  // جلب تفاصيل طلب معين
  Future<void> fetchServiceRequestById(int requestId) async {
    emit(ServiceRequestsLoading());
    try {
      final request = await _apiService.getServiceRequestById(requestId);
      emit(ServiceRequestDetailLoaded(request));
    } catch (e) {
      emit(ServiceRequestsError(e.toString()));
    }
  }

  // إنشاء طلب جديد
  Future<void> createServiceRequest({
    required int customerId,
    required String serviceType,
    required String city,
    required String region,
    String? additionalInfo,
    DateTime? preferredDate,
    String? preferredTime,
    required String scheduleType,
    List<String>? flexibleScheduleDays,
    List<String>? flexibleTimeSlots,
    required String description,
    required String budgetType,
    String? budgetMinHourly,
    String? budgetMaxHourly,
    String? fixedPriceOffer,
    List<String>? preferredQualifications,
  }) async {
    emit(ServiceRequestsLoading());
    try {
      final newRequest = await _apiService.createServiceRequest(
        customerId: customerId,
        serviceType: serviceType,
        city: city,
        region: region,
        additionalInfo: additionalInfo,
        preferredDate: preferredDate,
        preferredTime: preferredTime,
        scheduleType: scheduleType,
        flexibleScheduleDays: flexibleScheduleDays,
        flexibleTimeSlots: flexibleTimeSlots,
        description: description,
        budgetType: budgetType,
        budgetMinHourly: budgetMinHourly,
        budgetMaxHourly: budgetMaxHourly,
        fixedPriceOffer: fixedPriceOffer,
        preferredQualifications: preferredQualifications,
      );
      emit(ServiceRequestCreated(newRequest));
    } catch (e) {
      emit(ServiceRequestsError(e.toString()));
    }
  }
}