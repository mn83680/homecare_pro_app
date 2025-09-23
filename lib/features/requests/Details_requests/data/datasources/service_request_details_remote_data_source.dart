// lib/features/requests/Details_requests/data/datasources/service_request_details_remote_data_source.dart

import 'package:dio/dio.dart';
import '../../../../../core/ApiClient.dart';
import '../../../../../core/errors/exceptions.dart';
import '../models/service_request_model_details.dart';

abstract class ServiceRequestDetailsRemoteDataSource {
  Future<ServiceRequestModelDetails> getServiceRequestDetails(int id);
}

class ServiceRequestDetailsRemoteDataSourceImpl implements ServiceRequestDetailsRemoteDataSource {
  final Dio dio;

  ServiceRequestDetailsRemoteDataSourceImpl() : dio = ApiClient.create();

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