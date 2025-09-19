import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'request_offers_state.dart';

class RequestOffersCubit extends Cubit<RequestOffersState> {
  final ApiService _apiService;

  RequestOffersCubit(this._apiService) : super(RequestOffersInitial());

  // قبول عرض
  Future<void> acceptOffer({
    required int requestId,
    required int offerId,
  }) async {
    emit(RequestOffersLoading());
    try {
      await _apiService.acceptOffer(
        requestId: requestId,
        offerId: offerId,
      );
      emit(OfferAccepted());
    } catch (e) {
      emit(RequestOffersError(e.toString()));
    }
  }
}