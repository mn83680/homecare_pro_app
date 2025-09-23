import '../entities/service_request.dart';
import '../repositories/service_request_repository.dart';

class GetMyServiceRequests {
  final ServiceRequestRepository repository;

  GetMyServiceRequests(this.repository);

  // الحل: قم بإرجاع الـ Future مباشرةً
  Future<List<ServiceRequest>> call() {
    return repository.getMyServiceRequests();
  }
}