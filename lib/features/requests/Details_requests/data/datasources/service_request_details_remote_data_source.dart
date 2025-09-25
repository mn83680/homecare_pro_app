// lib/features/requests/Details_requests/data/datasources/service_request_details_remote_data_source.dart

import 'package:dio/dio.dart'; // ✅ تأكد من استيراد Dio
import '../../../../../core/errors/exceptions.dart';
import '../models/service_request_model_details.dart';

abstract class ServiceRequestDetailsRemoteDataSource {
  Future<ServiceRequestModelDetails> getServiceRequestDetails(int id);
}

class ServiceRequestDetailsRemoteDataSourceImpl implements ServiceRequestDetailsRemoteDataSource {
  // ✅ أضف هنا final Dio dio;
  final Dio dio;

  ServiceRequestDetailsRemoteDataSourceImpl({required this.dio});

  @override
  Future<ServiceRequestModelDetails> getServiceRequestDetails(int id) async {
    try {
      final response = await dio.get('service-requests/$id');
      if (response.statusCode == 200) {
        return ServiceRequestModelDetails.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to load details');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.message ?? 'Unknown error occurred');
    }
  }
}