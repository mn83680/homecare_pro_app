// notification_repository.dart (واجهة)

import 'package:dartz/dartz.dart';
import '../../../../core/errors/Failure.dart';
import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications({
    required int userId,
    required String userRole,
    bool? isRead,
    String? search,
    int page,
    int limit,
  });

  // 🟢 إضافة العقد الجديد لجلب عدد الإشعارات غير المقروءة
  Future<Either<Failure, int>> getUnreadNotificationsCount({
    required int userId,
    required String userRole,
  });
}