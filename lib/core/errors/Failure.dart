// lib/core/errors/failures.dart
import 'package:equatable/equatable.dart';
import 'exceptions.dart';

/// الكلاس الأب لجميع أنواع الـ Failure في طبقة الدومين/اليوزكيس.
abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];

  @override
  String toString() => message;
}

/// خطأ خاص بالخادم (Server).
class ServerFailure extends Failure {
  const ServerFailure({required String message}) : super(message: message);
}

/// خطأ خاص بالتخزين المؤقت (Cache).
class CacheFailure extends Failure {
  const CacheFailure({required String message}) : super(message: message);
}

/// خطأ خاص بالشبكة (مثل انقطاع الاتصال).
class NetworkFailure extends Failure {
  const NetworkFailure({required String message}) : super(message: message);
}

/// خطأ خاص بتحويل البيانات (Parsing / Decoding).
class ParsingFailure extends Failure {
  const ParsingFailure({required String message}) : super(message: message);
}

/// خطأ غير معروف أو غير متوقع.
class UnknownFailure extends Failure {
  const UnknownFailure({String message = 'حدث خطأ غير متوقع'})
      : super(message: message);
}

/// محوّل صغير من Exceptions إلى Failures — مفيد في الريبو/اليوزكيس.
Failure failureFromException(Object error, {String defaultMessage = 'حدث خطأ غير متوقع'}) {
  if (error is ServerException) {
    // يحتوي غالبًا على رسالة بشرية وكود الحالة.
    return ServerFailure(message: error.toString());
  }
  if (error is CacheException) {
    return CacheFailure(message: error.toString());
  }
  if (error is NetworkException) {
    return NetworkFailure(message: error.toString());
  }
  if (error is ParsingException) {
    return ParsingFailure(message: error.toString());
  }
  if (error is UnknownException) {
    return UnknownFailure(message: error.toString());
  }
  // أي شيء آخر
  return UnknownFailure(message: error.toString().trim().isEmpty ? defaultMessage : error.toString());
}
