import 'package:dio/dio.dart';
import '../../../../../core/errors/exceptions.dart';
import '../models/offer_model.dart';

abstract class OffersRemoteDataSource {
  Future<List<OfferModel>> getOffersForRequest(int requestId);
  Future<void> acceptOffer(int requestId, int offerId);
}

class OffersRemoteDataSourceImpl implements OffersRemoteDataSource {
  final Dio dio;

  OffersRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<OfferModel>> getOffersForRequest(int requestId) async {
    try {
      final response = await dio.get('/requests/$requestId/offers/'); //
      if (response.statusCode == 200) {
        final data = response.data;
        // التعامل مع احتمال أن تكون البيانات داخل 'data' أو مباشرة كقائمة
        final List<dynamic> jsonList = (data is Map && data.containsKey('data'))
            ? data['data']
            : (data is List ? data : []);

        return jsonList.map((json) => OfferModel.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw ServerException();
      }
    } on DioException {
      throw ServerException();
    }
  }

  @override
  Future<void> acceptOffer(int requestId, int offerId) async {
    try {
      // PUT request
      final response = await dio.put('/requests/$requestId/offers/$offerId/accept/');

      if (response.statusCode == 200) {
        return; // العملية نجحت
      } else {
        throw ServerException(message: 'Failed to accept offer');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.message ?? 'Unknown error');
    }
  }
}