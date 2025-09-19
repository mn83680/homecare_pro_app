import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'provider_requests_state.dart';

class ProviderRequestsCubit extends Cubit<ProviderRequestsState> {
  final ApiService _apiService;

  ProviderRequestsCubit(this._apiService) : super(ProviderRequestsInitial());

  // جلب الطلبات لمقدم الخدمة
  Future<void> fetchProviderRequests({
    required int providerId,
    String? serviceType,
    bool? showNewOnly,
  }) async {
    emit(ProviderRequestsLoading());
    try {
      final requests = await _apiService.getProviderRequests(
        providerId: providerId,
        serviceType: serviceType,
        showNewOnly: showNewOnly,
      );
      emit(ProviderRequestsLoaded(requests));
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }
}