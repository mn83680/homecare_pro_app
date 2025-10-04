import 'package:equatable/equatable.dart';

/// الكلاس الأب لجميع أنواع الأخطاء في التطبيق.
abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object> get props => [message];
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
