import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/Failure.dart';
import '../domain/usecases/get_offers_for_request.dart';
import 'offers_state.dart';

class OffersCubit extends Cubit<OffersState> {
  final GetOffersForRequest getOffersForRequest;

  OffersCubit({required this.getOffersForRequest}) : super(OffersInitial());

  Future<void> fetchOffers(int requestId) async {
    emit(OffersLoading());
    final offersResult = await getOffersForRequest(requestId);
    offersResult.fold(
          (Failure failure) {
        emit(const OffersError(message: 'Failed to fetch offers.'));
      },
          (offers) {
        emit(OffersLoaded(offers: offers));
      },
    );
  }
}