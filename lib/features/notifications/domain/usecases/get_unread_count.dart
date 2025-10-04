// lib/features/notifications/domain/usecases/get_unread_count.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/Failure.dart';
import '../repositories/notification_repository.dart';

class GetUnreadCount {
  final NotificationRepository repository;

  GetUnreadCount(this.repository);

  Future<Either<Failure, int>> call({
    required int userId,
    required String userRole,
  }) async {
    // ⚠️ يتطلب إضافة الدالة getUnreadCount في NotificationRepositoryImpl
    return await repository.getUnreadNotificationsCount(
      userId: userId,
      userRole: userRole,
    );
  }
}