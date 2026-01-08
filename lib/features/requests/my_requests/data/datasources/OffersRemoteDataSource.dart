import 'package:dio/dio.dart';
import '../../../../../../core/ApiClient.dart';
import '../../../../../../core/errors/exceptions.dart';

abstract class OffersRemoteDataSource {
  Future<List<dynamic>> getOffers(int requestId);
}

class OffersRemoteDataSourceImpl implements OffersRemoteDataSource {
  final Dio dio;

  OffersRemoteDataSourceImpl() : dio = ApiClient.create();

  @override
  Future<List<dynamic>> getOffers(int requestId) async {
    try {
      //
      final response = await dio.get('requests/$requestId/offers/');

      if (response.statusCode == 200) {
        // نفترض أن الـ API يرجع قائمة مباشرة أو داخل 'data'
        // بناءً على نمط مشروعك، غالبًا تكون داخل 'data' أو مباشرة List
        // سنفحص النوع للاحتياط
        if (response.data is List) {
          return response.data;
        } else if (response.data['data'] is List) {
          return response.data['data'];
        } else {
          return [];
        }
      } else {
        throw ServerException(message: 'Failed to load offers');
      }
    } on DioException catch (e) {
      // تجاهل الخطأ وإرجاع قائمة فارغة لتجنب كسر الشاشة الرئيسية
      // أو رمي استثناء حسب الرغبة. هنا سنعيد قائمة فارغة للأمان.
      return [];
    } catch (e) {
      return [];
    }
  }
}