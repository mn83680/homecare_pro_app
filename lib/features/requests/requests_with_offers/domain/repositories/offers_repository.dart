import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../entities/offer.dart';

abstract class OffersRepository {
  Future<Either<Failure, List<Offer>>> getOffersForRequest(int requestId);
  Future<Either<Failure, void>> acceptOffer(int requestId, int offerId);
}