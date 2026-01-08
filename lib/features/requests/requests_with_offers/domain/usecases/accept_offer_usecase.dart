import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/usecases/usecases.dart'; // تأكد من مسار Base UseCase لديك
import '../repositories/offers_repository.dart';

class AcceptOfferUseCase implements UseCase<void, AcceptOfferParams> {
  final OffersRepository repository;

  AcceptOfferUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(AcceptOfferParams params) {
    return repository.acceptOffer(params.requestId, params.offerId);
  }
}

class AcceptOfferParams extends Equatable {
  final int requestId;
  final int offerId;

  const AcceptOfferParams({required this.requestId, required this.offerId});

  @override
  List<Object?> get props => [requestId, offerId];
}