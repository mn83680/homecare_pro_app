// lib/features/notifications/presentation/manager/unread_count_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:homecare/core/local_storage_service.dart'; // 🟢 استيراد الخدمة
import '../domain/usecases/get_unread_count.dart';

/// ✅ State class (بدون تغيير)
@immutable
class UnreadCountState extends Equatable {
  final int count;
  final bool isLoading;

  const UnreadCountState({
    this.count = 0,
    this.isLoading = false,
  });

  @override
  List<Object> get props => [count, isLoading];

  UnreadCountState copyWith({
    int? count,
    bool? isLoading,
  }) {
    return UnreadCountState(
      count: count ?? this.count,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// ✅ Cubit class
class UnreadCountCubit extends Cubit<UnreadCountState> {
  final GetUnreadCount getUnreadCountUseCase;
  final LocalStorageService localStorageService; // 🟢 تم استبدال userId/userRole بالخدمة

  UnreadCountCubit({
    required this.getUnreadCountUseCase,
    required this.localStorageService, // 🟢 تم التحديث
  }) : super(const UnreadCountState());

  /// جلب عدد الإشعارات غير المقروءة
  Future<void> fetchCount() async {
    if (state.count == 0) {
      emit(state.copyWith(isLoading: true));
    }

    try {
      // 🟢 الخطوة 1: جلب الهوية والدور من التخزين المحلي
      final userIdStr = await localStorageService.getUserId();
      // ⚠️ يجب تعديل هذا ليجلب الدور ديناميكياً إذا كنت تحفظه في التخزين
      final userRole = 'administrator'; // قيمة افتراضية أو يجب جلبها من التخزين

      final int userId = int.tryParse(userIdStr ?? '0') ?? 0;

      if (userId == 0) {
        // لا يمكن جلب العدد إذا لم يكن المستخدم مسجلاً
        emit(state.copyWith(count: 0, isLoading: false));
        return;
      }

      // 🟢 الخطوة 2: تمرير القيم المسترجعة إلى الـ Use Case
      final result = await getUnreadCountUseCase(
        userId: userId,
        userRole: userRole,
      );

      result.fold(
            (failure) {
          // في حالة الفشل، نبقي العدد القديم ونوقف التحميل
          emit(state.copyWith(isLoading: false));
        },
            (count) {
          emit(UnreadCountState(count: count, isLoading: false));
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      debugPrint('Error fetching unread count: $e');
    }
  }

  /// تصفير العداد عند فتح شاشة الإشعارات
  void markAllRead() {
    if (state.count > 0) {
      emit(state.copyWith(count: 0, isLoading: false));
    }
  }
}