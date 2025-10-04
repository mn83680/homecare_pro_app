part of 'notifications_cubit.dart';

@immutable
abstract class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object> get props => [];
}

/// الحالة الأولية
class NotificationsInitial extends NotificationsState {}

/// حالة تحميل البيانات
class NotificationsLoading extends NotificationsState {}

/// حالة نجاح جلب البيانات
class NotificationsLoaded extends NotificationsState {
  final List<NotificationEntity> notifications;

  const NotificationsLoaded(this.notifications);

  @override
  List<Object> get props => [notifications];
}

/// حالة حدوث خطأ (مع رسالة واضحة للمستخدم)
class NotificationsError extends NotificationsState {
  final String message;

  const NotificationsError(this.message);

  @override
  List<Object> get props => [message];
}
