// lib/core/errors/exceptions.dart
import 'package:dio/dio.dart';

/// استثناءات طبقة البيانات (Data Layer) التي يمكن رميها من الـ DataSource/Repository.
/// الهدف: حمل رسالة بشرية مفهومة + معلومات اختيارية عن الكود و Retry-After.

class ServerException implements Exception {
  /// رسالة بشرية مفهومة لعرضها للمستخدم.
  final String? message;

  /// كود الاستجابة HTTP إن وُجد (مثل 400/429/503).
  final int? statusCode;

  /// ثواني الانتظار المقترحة من الخادم (من هيدر Retry-After) إن وُجدت.
  final int? retryAfterSeconds;

  const ServerException({
    this.message,
    this.statusCode,
    this.retryAfterSeconds,
  });

  /// طباعة الرسالة بشكل واضح بدل "Instance of 'ServerException'".
  @override
  String toString() {
    final code = statusCode != null ? ' (code: $statusCode)' : '';
    final ra = retryAfterSeconds != null ? ' [retryAfter: ${retryAfterSeconds}s]' : '';
    return (message?.trim().isNotEmpty ?? false)
        ? '${message!}$code$ra'
        : 'ServerException$code$ra';
  }

  /// إنشاء ServerException من استجابة Dio (تفيد لتجميع منطق الرسائل بمكان واحد).
  factory ServerException.fromDioResponse(Response res) {
    final code = res.statusCode;
    final retry = _parseRetryAfter(res.headers.map);

    final msgFromBody = _extractErrorMessage(res.data);
    String? finalMsg;

    switch (code) {
      case 400:
        finalMsg = msgFromBody?.isNotEmpty == true
            ? 'طلب غير صالح: $msgFromBody'
            : 'الطلب غير صالح. تأكد من الصورة والحقول المطلوبة.';
        break;
      case 401:
        finalMsg = 'الجلسة انتهت أو غير مصرح بها. سجّل الدخول من جديد.';
        break;
      case 403:
        finalMsg = 'لا تملك صلاحية لتنفيذ هذا الإجراء.';
        break;
      case 404:
        finalMsg = 'المورد المطلوب غير موجود.';
        break;
      case 429:
        finalMsg = retry != null
            ? 'تم تجاوز الحد من الطلبات. أعد المحاولة بعد $retry ثانية.'
            : 'تم تجاوز الحد من الطلبات. الرجاء المحاولة لاحقًا.';
        break;
      case 500:
        finalMsg = 'عطل داخلي في الخادم. الرجاء المحاولة لاحقًا.';
        break;
      case 502:
        finalMsg = 'بوابة غير صالحة (Bad Gateway). حاول لاحقًا.';
        break;
      case 503:
        finalMsg = retry != null
            ? 'الخدمة غير متاحة مؤقتًا. أعد المحاولة بعد $retry ثانية.'
            : 'الخدمة غير متاحة مؤقتًا. حاول بعد قليل.';
        break;
      default:
        finalMsg = (msgFromBody?.isNotEmpty ?? false)
            ? 'فشل الطلب ($code): $msgFromBody'
            : 'فشل الطلب بحالة ($code).';
    }

    return ServerException(
      message: finalMsg,
      statusCode: code,
      retryAfterSeconds: retry,
    );
  }

  /// استخراج رسالة خطأ من البودي إن وُجدت (fields شائعة مثل: error/detail/message).
  static String? _extractErrorMessage(dynamic data) {
    try {
      if (data is Map) {
        final m = data.map((k, v) => MapEntry(k.toString(), v));
        final candidates = ['error', 'detail', 'message', 'warning'];
        for (final key in candidates) {
          final val = m[key];
          if (val == null) continue;
          final s = val.toString().trim();
          if (s.isNotEmpty) return s;
        }
      } else if (data != null) {
        final s = data.toString().trim();
        if (s.isNotEmpty) return s;
      }
    } catch (_) {}
    return null;
  }

  /// محاولة قراءة Retry-After من الهيدرز (عدد ثوانٍ).
  static int? _parseRetryAfter(Map<String, List<String>> headers) {
    try {
      final key = headers.keys.firstWhere(
            (k) => k.toLowerCase() == 'retry-after',
        orElse: () => '',
      );
      if (key.isEmpty) return null;
      final values = headers[key];
      if (values == null || values.isEmpty) return null;
      final raw = values.first.trim();
      // غالبًا يكون رقم ثوانٍ. لو تاريخ RFC سنتركه.
      final seconds = int.tryParse(raw);
      return seconds;
    } catch (_) {
      return null;
    }
  }
}

class CacheException implements Exception {
  final String? message;
  const CacheException({this.message});

  @override
  String toString() => message ?? 'CacheException';
}

class NetworkException implements Exception {
  final String? message;
  const NetworkException({this.message});

  @override
  String toString() => message ?? 'NetworkException';
}

class ParsingException implements Exception {
  final String? message;
  const ParsingException({this.message});

  @override
  String toString() => message ?? 'ParsingException';
}

class UnknownException implements Exception {
  final String? message;
  const UnknownException({this.message});

  @override
  String toString() => message ?? 'UnknownException';
}
