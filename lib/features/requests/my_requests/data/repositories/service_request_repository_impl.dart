import '../../../requests_with_offers/data/datasources/offers_remote_data_source.dart';
import '../../domain/entities/service_request.dart';
import '../../domain/repositories/service_request_repository.dart';
import '../datasources/service_request_remote_data_source.dart';
import '../../../../../core/errors/exceptions.dart';

// ✅ استيراد مصدر بيانات العروض من المسار الصحيح (بناءً على ملفاتك)

class ServiceRequestRepositoryImpl implements ServiceRequestRepository {
  final ServiceRequestRemoteDataSource remoteDataSource;
  final OffersRemoteDataSource offersDataSource; // ✅

  ServiceRequestRepositoryImpl({
    required this.remoteDataSource,
    required this.offersDataSource, // ✅ حقن التبعية
  });

  @override
  Future<List<ServiceRequest>> getMyServiceRequests() async {
    try {
      // 1. جلب الطلبات
      final models = await remoteDataSource.getMyServiceRequests();

      // 2. حلقة تكرار لجلب العروض لكل طلب وحساب عددها
      final requestsWithCountsFutures = models.map((request) async {
        try {
          // نستخدم الدالة الموجودة في OffersRemoteDataSource التي رفعتها
          final offers = await offersDataSource.getOffersForRequest(request.id);
          return request.copyWith(offersCount: offers.length);
        } catch (e) {
          return request; // في حال الخطأ نعود بالطلب كما هو
        }
      });

      return await Future.wait(requestsWithCountsFutures);
    } on ServerException catch (e) {
      throw Exception(e.message);
    }
  }
}