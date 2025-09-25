import '../entities/ServiceEntity.dart';
import '../repositories/services_repository.dart';

class GetServicesUseCase {
  final ServicesRepository repository;

  GetServicesUseCase(this.repository);

  Future<List<ServiceEntity>> call() {
    return repository.getServices();
  }
}