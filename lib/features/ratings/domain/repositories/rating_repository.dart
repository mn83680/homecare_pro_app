import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../data/models/review_model.dart';

abstract class RatingRepository {
  Future<Either<Failure, void>> submitReview(ReviewModel review);

  // ✅ الدوال الجديدة التي كانت ناقصة وتسبب الخطأ
  Future<Either<Failure, List<ReviewModel>>> getReviews(int providerId);
  Future<Either<Failure, void>> updateReview(ReviewModel review);
  Future<Either<Failure, void>> deleteReview(int reviewId);
}