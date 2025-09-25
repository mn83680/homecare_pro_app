import 'package:dio/dio.dart';
import '../../../../../core/errors/exceptions.dart';
import '../models/offer_model.dart';

abstract class OffersRemoteDataSource {
  Future<List<OfferModel>> getOffersForRequest(int requestId);
}

class OffersRemoteDataSourceImpl implements OffersRemoteDataSource {
  final Dio dio;

  OffersRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<OfferModel>> getOffersForRequest(int requestId) async {
    try {
      final response = await dio.get('/requests/$requestId/offers/');
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.data['data'] as List<dynamic>;
        return jsonList.map((json) => OfferModel.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        throw ServerException();
      }
    } on DioException {
      throw ServerException();
    }
  }
}