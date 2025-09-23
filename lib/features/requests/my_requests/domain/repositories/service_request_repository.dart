// هذا الملف يجب أن يستورد الـ Entity فقط
import '../entities/service_request.dart';

abstract class ServiceRequestRepository {
  Future<List<ServiceRequest>> getMyServiceRequests();
}