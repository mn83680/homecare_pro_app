import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/usecases/usecases.dart';
import '../entities/offer.dart';
import '../repositories/offers_repository.dart';

class GetOffersForRequest implements UseCase<List<Offer>, int> {
  final OffersRepository repository;

  GetOffersForRequest(this.repository);

  @override
  Future<Either<Failure, List<Offer>>> call(int params) {
    return repository.getOffersForRequest(params);
  }
}