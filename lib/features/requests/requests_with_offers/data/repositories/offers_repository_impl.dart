import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/errors/exceptions.dart';

import '../../domain/entities/offer.dart';
import '../../domain/repositories/offers_repository.dart';
import '../datasources/offers_remote_data_source.dart';

class OffersRepositoryImpl implements OffersRepository {
  final OffersRemoteDataSource remoteDataSource;

  OffersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Offer>>> getOffersForRequest(int requestId) async {
    try {
      final offers = await remoteDataSource.getOffersForRequest(requestId);
      return Right(offers);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Failed to fetch offers'));
    }
  }

  @override
  Future<Either<Failure, void>> acceptOffer(int requestId, int offerId) async {
    try {
      await remoteDataSource.acceptOffer(requestId, offerId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Failed to accept offer'));
    }
  }
}