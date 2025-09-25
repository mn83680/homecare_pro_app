// lib/features/services_management/data/datasources/services_remote_data_source.dart

import 'package:dio/dio.dart';
import 'package:homecare/core/errors/exceptions.dart';
import '../models/service_model.dart';

class ServicesRemoteDataSource {
  final Dio dio;
  ServicesRemoteDataSource(this.dio);

  // ✅ قم بتغيير baseUrl إلى سلسلة فارغة
  final String baseUrl = "";

  Future<List<ServiceModel>> fetchServices() async {
    try {
      final response = await dio.get("service-categories/"); // ✅ استخدم المسار الكامل هنا

      if (response.statusCode == 200 && response.data != null) {
        List<dynamic> servicesJson;

        if (response.data is List) {
          servicesJson = response.data;
        } else if (response.data is Map && response.data.containsKey('data')) {
          servicesJson = response.data['data'] as List<dynamic>;
        } else {
          throw ServerException(message: 'Invalid API response format');
        }

        return servicesJson.map((json) => ServiceModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch services. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data['message'] ?? 'Network error occurred');
    } catch (e) {
      throw ServerException(message: 'An unexpected error occurred: ${e.toString()}');
    }
  }
}