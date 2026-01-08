import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/models/review_model.dart';
import '../domain/repositories/rating_repository.dart'; // استخدمنا الريبو مباشرة للسرعة، يفضل UseCases

// --- States ---
abstract class RatingState extends Equatable {
  const RatingState();
  @override
  List<Object?> get props => [];
}

class RatingInitial extends RatingState {}
class RatingLoading extends RatingState {}
class RatingOperationSuccess extends RatingState { final String message; const RatingOperationSuccess(this.message); }
class RatingError extends RatingState { final String message; const RatingError(this.message); }

// ✅ الحالة الجديدة التي تحمل البيانات المفصلة
class RatingListLoaded extends RatingState {
  final ReviewModel? myReview;           // تقييمك لهذا الطلب (إن وجد)
  final List<ReviewModel> otherReviews;  // تقييمات الآخرين لهذا المزود

  const RatingListLoaded({this.myReview, required this.otherReviews});

  @override
  List<Object?> get props => [myReview, otherReviews];
}

// --- Cubit ---
class RatingCubit extends Cubit<RatingState> {
  final RatingRepository repository;

  RatingCubit({required this.repository}) : super(RatingInitial());

  // دالة لجلب وتقسيم التقييمات
  Future<void> fetchReviews({
    required int providerId,
    required int myRequestId,
    required int myCustomerId,
  }) async {
    emit(RatingLoading());
    final result = await repository.getReviews(providerId);

    result.fold(
          (failure) => emit(RatingError(failure.message)),
          (reviews) {
        // 1. البحث عن تقييمي الخاص بهذا الطلب تحديداً
        ReviewModel? myReview;
        try {
          myReview = reviews.firstWhere(
                  (r) => r.requestId == myRequestId && r.customerId == myCustomerId
          );
        } catch (_) {
          myReview = null; // لم يتم التقييم بعد
        }

        // 2. باقي التقييمات (نستثني تقييمنا الحالي من القائمة العامة للعرض)
        final otherReviews = reviews.where((r) => r.id != myReview?.id).toList();

        emit(RatingListLoaded(myReview: myReview, otherReviews: otherReviews));
      },
    );
  }

  Future<void> submitReview(ReviewModel review) async {
    emit(RatingLoading());
    final result = await repository.submitReview(review); // Create
    _handleResult(result, 'Review submitted successfully');
  }

  Future<void> updateReview(ReviewModel review) async {
    emit(RatingLoading());
    final result = await repository.updateReview(review);
    _handleResult(result, 'Review updated successfully');
  }

  Future<void> deleteReview(int reviewId) async {
    emit(RatingLoading());
    final result = await repository.deleteReview(reviewId);
    _handleResult(result, 'Review deleted successfully');
  }

  void _handleResult(var result, String successMsg) {
    result.fold(
          (failure) => emit(RatingError(failure.message)),
          (_) => emit(RatingOperationSuccess(successMsg)),
    );
  }
}