// lib/core/api/dio_consumer.dart
import 'package:dio/dio.dart';
import 'api_consumer.dart';

class DioConsumer implements ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio});

  @override
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await dio.get(path, queryParameters: queryParameters);
  }

  @override
  Future<Response> post(String path, {required Map<String, dynamic> data}) async {
    return await dio.post(path, data: data);
  }

  @override
  Future<Response> put(String path, {required Map<String, dynamic> data}) async {
    return await dio.put(path, data: data);
  }

  @override
  Future<Response> delete(String path) async {
    return await dio.delete(path);
  }
}