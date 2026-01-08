import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/usecases/get_offers_for_request.dart';
import '../domain/usecases/accept_offer_usecase.dart';
import 'offers_state.dart';

class OffersCubit extends Cubit<OffersState> {
  final GetOffersForRequest getOffersForRequest;
  final AcceptOfferUseCase acceptOfferUseCase;

  OffersCubit({
    required this.getOffersForRequest,
    required this.acceptOfferUseCase,
  }) : super(OffersInitial());

  Future<void> fetchOffers(int requestId) async {
    emit(OffersLoading());
    final result = await getOffersForRequest(requestId);
    result.fold(
          (failure) => emit(OffersError(message: failure.message)),
          (offers) => emit(OffersLoaded(offers: offers)),
    );
  }

  Future<void> acceptOffer(int requestId, int offerId) async {
    // إرسال حالة تحميل خاصة بالقبول
    emit(OfferAcceptingLoading());

    final result = await acceptOfferUseCase(AcceptOfferParams(
        requestId: requestId,
        offerId: offerId
    ));

    result.fold(
          (failure) => emit(OfferAcceptError(message: failure.message)),
          (success) {
        emit(const OfferAcceptSuccess(message: 'Offer accepted successfully!'));
        // ✅ إعادة تحميل العروض لتحديث الواجهة بالحالة الجديدة
        fetchOffers(requestId);
      },
    );
  }
}