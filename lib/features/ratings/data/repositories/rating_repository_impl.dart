import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../domain/repositories/rating_repository.dart';
import '../../data/datasources/rating_remote_data_source.dart';
import '../../data/models/review_model.dart';

class RatingRepositoryImpl implements RatingRepository {
  final RatingRemoteDataSource remoteDataSource;

  RatingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> submitReview(ReviewModel review) async {
    try {
      await remoteDataSource.createReview(review);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Review failed'));
    }
  }
  // (تأكد من تحديث الواجهة Interface في domain أولاً بإضافة الدوال الجديدة)

  @override
  Future<Either<Failure, List<ReviewModel>>> getReviews(int providerId) async {
    try {
      final reviews = await remoteDataSource.getReviews(providerId);
      return Right(reviews);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Failed to fetch reviews'));
    }
  }

  @override
  Future<Either<Failure, void>> updateReview(ReviewModel review) async {
    try {
      await remoteDataSource.updateReview(review);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Failed to update review'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteReview(int reviewId) async {
    try {
      await remoteDataSource.deleteReview(reviewId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Failed to delete review'));
    }
  }
}