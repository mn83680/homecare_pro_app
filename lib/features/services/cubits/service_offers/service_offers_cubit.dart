import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'service_offers_state.dart';

class ServiceOffersCubit extends Cubit<ServiceOffersState> {
  final ApiService _apiService;

  ServiceOffersCubit(this._apiService) : super(ServiceOffersInitial());

  // جلب جميع العروض
  Future<void> fetchAllOffers() async {
    emit(ServiceOffersLoading());
    try {
      final offers = await _apiService.getOffers();
      emit(ServiceOffersLoaded(offers));
    } catch (e) {
      emit(ServiceOffersError(e.toString()));
    }
  }

  // جلب العروض الخاصة بطلب معين (للعميل)
  Future<void> fetchOffersForRequest(int requestId) async {
    emit(ServiceOffersLoading());
    try {
      final offers = await _apiService.getCustomerOffersForRequest(requestId);
      emit(ServiceOffersLoaded(offers));
    } catch (e) {
      emit(ServiceOffersError(e.toString()));
    }
  }
}