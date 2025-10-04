// notification_remote_data_source.dart

import 'package:dio/dio.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/notification_model.dart';


abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotificationsList({
    required int userId,
    required String userRole,
    bool? isRead,
    String? search,
    String? sortBy,
    int page,
    int limit,
  });

  Future<int> getUnreadCount({
    required int userId,
    required String userRole,
  });
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final Dio dio;
  // 🟢 تم الحذف: لم نعد بحاجة للرابط الثابت هنا
  // final String baseUrl = "http://192.168.1.14:9500/api/";
  // final String apiPath = "notifications/";

  NotificationRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<NotificationModel>> getNotificationsList({
    required int userId,
    required String userRole,
    bool? isRead,
    String? search,
    String? sortBy,
    int page = 1,
    int limit = 20,
  }) async {
    final Map<String, dynamic> queryParameters = {
      'user_id': userId,
      'user_role': userRole,
      'page': page,
      'limit': limit,
      if (isRead != null) 'is_read': isRead,
      if (search != null && search.isNotEmpty) 'search': search,
      if (sortBy != null && sortBy.isNotEmpty) 'sort_by': sortBy,
    };

    try {
      // 🟢 تعديل: استخدام المسار النسبي فقط. الرابط الأساسي موجود في dio.
      final response = await dio.get(
        'notifications/',
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.data;
        return jsonList
            .map((json) => NotificationModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(message: 'Failed to load notifications: Status ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data?.toString() ?? e.message ?? 'Network Error');
    }
  }

  @override
  Future<int> getUnreadCount({
    required int userId,
    required String userRole,
  }) async {
    final Map<String, dynamic> queryParameters = {
      'user_id': userId,
      'user_role': userRole,
      'unread_only': true,
      'count_only': true,
    };

    try {
      // 🟢 تعديل: استخدام المسار النسبي فقط
      final response = await dio.get(
        'notifications/',
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200) {
        if (response.data is int) {
          return response.data as int;
        } else if (response.data is Map && response.data.containsKey('count')) {
          final dynamic countData = response.data['count'];
          if (countData is int) {
            return countData;
          } else if (countData is num) {
            return countData.toInt();
          }
          return 0;
        } else {
          return 0;
        }
      } else {
        throw ServerException(message: 'Failed to fetch unread count: Status ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(message: e.response?.data?.toString() ?? e.message ?? 'Network Error for count');
    }
  }
}