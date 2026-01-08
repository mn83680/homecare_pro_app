import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/usecases/usecases.dart'; // Base UseCase
import '../repositories/rating_repository.dart';
import '../../data/models/review_model.dart';

class SubmitReviewUseCase implements UseCase<void, ReviewModel> {
  final RatingRepository repository;

  SubmitReviewUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ReviewModel params) {
    return repository.submitReview(params);
  }
}