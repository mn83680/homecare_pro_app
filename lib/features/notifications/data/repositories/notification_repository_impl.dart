// notification_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/errors/Failure.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_data_source.dart';
import '../models/notification_model.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  // الدالة القديمة لجلب القائمة (لم تُعدَّل)
  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    required int userId,
    required String userRole,
    bool? isRead,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final List<NotificationModel> remoteNotifications =
      await remoteDataSource.getNotificationsList(
        userId: userId,
        userRole: userRole,
        isRead: isRead,
        search: search,
        page: page,
        limit: limit,
      );
      return Right(remoteNotifications);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Server error occurred'));
    } on DioException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Network Error'));
    } catch (e) {
      return Left(ServerFailure(message: 'An unexpected error occurred.'));
    }
  }

  // 🟢 تنفيذ الدالة الجديدة لجلب العدد
  @override
  Future<Either<Failure, int>> getUnreadNotificationsCount({
    required int userId,
    required String userRole,
  }) async {
    try {
      final int count = await remoteDataSource.getUnreadCount(
        userId: userId,
        userRole: userRole,
      );
      return Right(count);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Server error occurred while fetching count.'));
    } on DioException catch (e) {
      return Left(ServerFailure(message: e.message ?? 'Network Error while fetching count.'));
    } catch (e) {
      return Left(ServerFailure(message: 'An unexpected error occurred while fetching count.'));
    }
  }
}