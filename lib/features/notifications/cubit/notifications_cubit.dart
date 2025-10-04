import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:homecare/features/notifications/domain/entities/notification_entity.dart';
import 'package:homecare/core/local_storage_service.dart';
import 'package:homecare/features/notifications/domain/usecases/get_notifications.dart';
import 'package:homecare/core/errors/Failure.dart' ;
part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotifications getNotificationsUseCase;
  final LocalStorageService localStorageService;

  NotificationsCubit({
    required this.getNotificationsUseCase,
    required this.localStorageService,
  }) : super(NotificationsInitial());

  Future<String> _getUserRole() async {
    // ⚠️ عدلها لو تحفظ الدور في التخزين
    return 'customer';
  }

  Future<void> fetchNotifications({
    bool? isRead,
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    if (page == 1) {
      emit(NotificationsLoading());
    }

    try {
      final userIdStr = await localStorageService.getUserId();
      final userRole = await _getUserRole();
      final int userId = int.tryParse(userIdStr ?? '0') ?? 0;

      if (userId == 0) {
        emit(const NotificationsError('المستخدم غير مسجل دخوله.'));
        return;
      }

      final result = await getNotificationsUseCase(
        userId: userId,
        userRole: userRole,
        isRead: isRead,
        search: search,
        page: page,
        limit: limit,
      );

      result.fold(
            (failure) {
          // رسائل مخصصة
          String message;
          if (failure is ServerFailure) {
            message = 'مشكلة في الخادم: ${failure.message}';
          } else if (failure is NetworkFailure) {
            message = 'لا يوجد اتصال بالشبكة.';
          } else if (failure is ParsingFailure) {
            message = 'مشكلة في قراءة البيانات.';
          } else {
            message = failure.message;
          }
          emit(NotificationsError(message));
        },
            (notifications) {
          if (notifications.isEmpty) {
            emit(const NotificationsError('لا يوجد إشعارات بعد.'));
          } else {
            emit(NotificationsLoaded(notifications));
          }
        },
      );
    } catch (e, stack) {
      debugPrint('Error fetching notifications: $e\n$stack');
      emit(const NotificationsError('تعذر تحميل الإشعارات، حاول لاحقاً.'));
    }
  }
}
