// lib/features/requests/my_requests/data/datasources/service_request_remote_data_source.dart

import 'package:dio/dio.dart';
import '../../../../../core/ApiClient.dart';
import '../../../../../core/errors/exceptions.dart';
import '../models/service_request_model.dart';

abstract class ServiceRequestRemoteDataSource {
  Future<List<ServiceRequestModel>> getMyServiceRequests();
}

class ServiceRequestRemoteDataSourceImpl
    implements ServiceRequestRemoteDataSource {
  final Dio dio;

  ServiceRequestRemoteDataSourceImpl() : dio = ApiClient.create();

  @override
  Future<List<ServiceRequestModel>> getMyServiceRequests() async {
    try {
      final response = await dio.get('service-requests/');

      if (response.statusCode == 200) {
        // ✅ الحل: الوصول مباشرة إلى قائمة البيانات من مفتاح 'data'
        final List<dynamic> data = response.data['data'];

        // تحويل كل عنصر في القائمة إلى ServiceRequestModel
        return data.map((json) => ServiceRequestModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to load service requests');
      }
    } on DioException catch (e) {
      throw ServerException(
          message: e.message ?? 'Unknown error occurred');
    }
  }
}