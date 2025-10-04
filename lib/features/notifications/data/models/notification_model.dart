// notification_model.dart

import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required int id,
    required String title,
    required String message,
    required bool isRead,
    required DateTime createdAt,
    // نضيف الخصائص الخاصة بالـ API هنا إذا كانت ضرورية للتحويل الداخلي
    required int userId,
    required String userRole,
  }) : super(
    id: id,
    title: title,
    message: message,
    isRead: isRead,
    createdAt: createdAt,
  );

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int,
      userId: json['user_id'] as int, // للاستخدام الداخلي
      userRole: json['user_role'] as String, // للاستخدام الداخلي
      title: json['title'] as String,
      message: json['message'] as String,
      isRead: json['is_read'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    // يستخدم إذا أردنا إرسال الإشعار للخادم (ليس مطلوباً للـ GET)
    return {
      'id': id,
      'title': title,
      'message': message,
      'is_read': isRead,
      'created_at': createdAt.toIso8601String(),
    };
  }
}