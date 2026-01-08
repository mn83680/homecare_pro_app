// new_request_remote_data_source.dart

import 'package:dio/dio.dart';
import 'package:homecare/features/requests/my_requests/data/models/service_request_model.dart';
import 'package:homecare/core/errors/exceptions.dart';
import '../models/new_request_model.dart';
// 👆 هذا الـ import صحيح ومطلوب لـ NewRequestModel

abstract class NewRequestRemoteDataSource {
  Future<ServiceRequestModel> createNewRequest(NewRequestModel request);
// ‼️ تم حذف دالة generateDescription المكررة من هنا ‼️
}

class NewRequestRemoteDataSourceImpl implements NewRequestRemoteDataSource {
  final Dio dio;

  NewRequestRemoteDataSourceImpl({required this.dio});

  @override
  Future<ServiceRequestModel> createNewRequest(NewRequestModel request) async {
    try {
      final formData = FormData.fromMap({
        'customer_id': request.customerId,
        'service_type': request.serviceType,
        'city': request.city,
        'region': request.region,
        'description': request.description,
        'budget_type': request.budgetType,
        if (request.additionalInfo != null && request.additionalInfo!.isNotEmpty) 'additional_info': request.additionalInfo,
        if (request.flexibleScheduleDays != null && request.flexibleScheduleDays!.isNotEmpty) 'flexible_schedule_days[]': request.flexibleScheduleDays,
        if (request.fixedPriceOffer != null) 'fixed_price_offer': request.fixedPriceOffer,
        if (request.hourlyRateOffer != null) 'hourly_rate_offer': request.hourlyRateOffer,
        if (request.preferredDate != null && request.preferredDate!.isNotEmpty) 'preferred_date': request.preferredDate,
        if (request.preferredTime != null && request.preferredTime!.isNotEmpty) 'preferred_time': request.preferredTime,
      });

      final response = await dio.post(
        '/service-requests/',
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

// ‼️ تم حذف تنفيذ دالة generateDescription المكرر من هنا ‼️
}