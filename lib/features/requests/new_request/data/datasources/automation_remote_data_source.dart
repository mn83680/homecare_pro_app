import 'dart:io';
import 'package:dio/dio.dart';
import 'package:homecare/core/errors/exceptions.dart';
import '../models/ai_draft_model.dart';

abstract class AutomationRemoteDataSource {
  Future<AiDraftModel> generateDraft({required int customerId, required String imagePath});
  Future<void> acceptDraft({required Map<String, dynamic> data, File? imageFile});
}

class AutomationRemoteDataSourceImpl implements AutomationRemoteDataSource {
  final Dio dio;

  AutomationRemoteDataSourceImpl({required this.dio});

  @override
  Future<AiDraftModel> generateDraft({required int customerId, required String imagePath}) async {
    try {
      final formData = FormData.fromMap({
        'customer_id': customerId,
        'image': await MultipartFile.fromFile(imagePath),
      });

      // ملاحظة: تأكد من أن الـ dio المستخدم هنا هو ApiClient (Port 9000)
      final response = await dio.post(
        '/automation/generate-draft/',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200) {
        return AiDraftModel.fromJson(response.data);
      } else {
        throw ServerException.fromDioResponse(response);
      }
    } on DioException catch (e) {
      throw ServerException.fromDioResponse(e.response ?? Response(requestOptions: e.requestOptions, statusCode: 500));
    }
  }

  @override
  Future<void> acceptDraft({required Map<String, dynamic> data, File? imageFile}) async {
    try {
      // تحويل البيانات إلى Map ثم إضافة الصورة إليها إذا وجدت
      final Map<String, dynamic> payload = Map.from(data);

      if (imageFile != null) {
        payload['image'] = await MultipartFile.fromFile(imageFile.path);
      }

      final formData = FormData.fromMap(payload);

      final response = await dio.post(
        '/automation/accept/',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException.fromDioResponse(response);
      }
    } on DioException catch (e) {
      throw ServerException.fromDioResponse(e.response ?? Response(requestOptions: e.requestOptions, statusCode: 500));
    }
  }
}