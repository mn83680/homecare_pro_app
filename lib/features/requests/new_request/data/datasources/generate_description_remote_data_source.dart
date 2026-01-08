// lib/features/requests/new_request/data/datasources/generate_description_remote_data_source.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:homecare/core/errors/exceptions.dart';

import '../models/generated_description_model.dart';

abstract class GenerateDescriptionRemoteDataSource {
  Future<GeneratedDescriptionModel> generate({
    required int customerId,
    required String imagePath,
    void Function(int sent, int total)? onSendProgress,
  });
}

class GenerateDescriptionRemoteDataSourceImpl
    implements GenerateDescriptionRemoteDataSource {
  final Dio dio;
  GenerateDescriptionRemoteDataSourceImpl({required this.dio});

  @override
  Future<GeneratedDescriptionModel> generate({
    required int customerId,
    required String imagePath,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    // تأكد مسار موجود
    if (!await File(imagePath).exists()) {
      throw const ServerException(message: 'ملف الصورة غير موجود محليًا.');
    }

    final form = FormData.fromMap({
      'customer_id': customerId,
      'image': await MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split('/').last.endsWith('.jpg')
            ? imagePath.split('/').last
            : '${imagePath.split('/').last}.jpg', // اسم مناسب
      ),
    });

    // إعادة محاولة مرّة واحدة إذا 503 (backoff 4 ثوانٍ)
    int attempt = 0;
    while (true) {
      attempt++;
      try {
        print('[GenDesc][$attempt] -> POST /service-requests/generate-description/ file=${imagePath.split('/').last}');
        final res = await dio.post(
          '/service-requests/generate-description/',
          data: form,
          options: Options(
            contentType: 'multipart/form-data',
            headers: {
              'Accept': 'application/json',
              'X-Client': 'flutter-app',
            },
            validateStatus: (c) => c != null && c >= 200 && c < 600,
          ),
          onSendProgress: onSendProgress,
        );

        final sc = res.statusCode ?? 0;
        print('[GenDesc][$attempt] <- status=$sc');

        if (sc == 200) {
          final data = (res.data as Map).cast<String, dynamic>();
          return GeneratedDescriptionModel.fromJson(data);
        }

        // خصّص الرسالة من الاستجابة
        final serverEx = ServerException.fromDioResponse(res);

        if (sc == 503 && attempt == 1) {
          // backoff خفيف ثم إعادة محاولة
          final wait = serverEx.retryAfterSeconds ?? 4;
          await Future.delayed(Duration(seconds: wait));
          continue; // أعد المحاولة مرة ثانية فقط
        }

        throw serverEx;
      } on DioException catch (e) {
        final isTimeout = e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout;
        if (isTimeout) {
          if (attempt == 1) {
            await Future.delayed(const Duration(seconds: 3));
            continue;
          }
          throw const ServerException(message: 'انتهت مهلة الاتصال بالخادم. تحقق من الشبكة وحاول مجددًا.');
        }
        throw ServerException(message: e.message ?? 'تعذر الوصول إلى الخادم.');
      }
    }
  }
}
