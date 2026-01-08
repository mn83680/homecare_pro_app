import 'package:dio/dio.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/rating_api_client.dart';
import '../models/review_model.dart';

abstract class RatingRemoteDataSource {
  Future<void> createReview(ReviewModel review);
  Future<List<ReviewModel>> getReviews(int providerId); // ✅ جلب القائمة
  Future<void> updateReview(ReviewModel review);        // ✅ تعديل
  Future<void> deleteReview(int reviewId);              // ✅ حذف
}

class RatingRemoteDataSourceImpl implements RatingRemoteDataSource {
  final Dio dio;

  RatingRemoteDataSourceImpl() : dio = RatingApiClient.create();

  @override
  Future<void> createReview(ReviewModel review) async {
    try {
      final formData = FormData.fromMap({
        'customer_id': review.customerId,
        'rating': review.rating,
        'review_text': review.reviewText,
        'provider_id': review.providerId,
        'request_id': review.requestId,
      });
      final response = await dio.post('/reviews/', data: formData);
      if (response.statusCode != 201) throw ServerException(message: 'Failed to create review');
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data.toString() ?? 'Error creating review');
    }
  }

  @override
  Future<List<ReviewModel>> getReviews(int providerId) async {
    try {
      // GET /reviews/?provider={id}
      final response = await dio.get('/reviews/', queryParameters: {'provider': providerId});

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data is Map ? response.data['results'] ?? [] : response.data;
        return data.map((json) => ReviewModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch reviews');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.message);
    }
  }

  @override
  Future<void> updateReview(ReviewModel review) async {
    try {
      if (review.id == null) throw ServerException(message: 'Review ID is missing');

      final formData = FormData.fromMap({
        'customer_id': review.customerId,
        'rating': review.rating,
        'review_text': review.reviewText,
        // حسب الـ Swagger: provider_id و request_id هي ReadOnly في التعديل، لكن customer_id مطلوب
      });

      // PUT /reviews/{id}/
      final response = await dio.put('/reviews/${review.id}/', data: formData);
      if (response.statusCode != 200) throw ServerException(message: 'Failed to update review');
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data.toString() ?? 'Error updating review');
    }
  }

  @override
  Future<void> deleteReview(int reviewId) async {
    try {
      // DELETE /reviews/{id}/
      final response = await dio.delete('/reviews/$reviewId/');
      if (response.statusCode != 204) throw ServerException(message: 'Failed to delete review');
    } on DioException catch (e) {
      throw ServerException(message: e.message);
    }
  }
}