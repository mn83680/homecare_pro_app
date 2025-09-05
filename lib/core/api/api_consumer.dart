// lib/core.api/api_consumer.dart
import 'package:dio/dio.dart';

abstract class ApiConsumer {
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters});
  Future<Response> post(String path, {required Map<String, dynamic> data});
  Future<Response> put(String path, {required Map<String, dynamic> data});
  Future<Response> delete(String path);
}