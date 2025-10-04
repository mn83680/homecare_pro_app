// get_notifications.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/Failure.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotifications {
  final NotificationRepository repository;

  GetNotifications(this.repository);

  Future<Either<Failure, List<NotificationEntity>>> call({
    required int userId,
    required String userRole,
    bool? isRead,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    return await repository.getNotifications(
      userId: userId,
      userRole: userRole,
      isRead: isRead,
      search: search,
      page: page,
      limit: limit,
    );
  }
}