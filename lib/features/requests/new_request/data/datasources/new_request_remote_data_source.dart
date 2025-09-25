import 'package:dio/dio.dart';
import 'package:homecare/features/requests/my_requests/data/models/service_request_model.dart';
import 'package:homecare/core/errors/exceptions.dart';
import '../models/new_request_model.dart';

abstract class NewRequestRemoteDataSource {
  Future<ServiceRequestModel> createNewRequest(NewRequestModel request);
}

class NewRequestRemoteDataSourceImpl implements NewRequestRemoteDataSource {
  final Dio dio;

  NewRequestRemoteDataSourceImpl({required this.dio});

  @override
  Future<ServiceRequestModel> createNewRequest(NewRequestModel request) async {
    try {
      final Map<String, dynamic> body = request.toJson();
      final formData = FormData.fromMap(body);

      final response = await dio.post(
        'service-requests/create/',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return ServiceRequestModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to create new request: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data?.toString() ?? e.message);
    }
  }
}
