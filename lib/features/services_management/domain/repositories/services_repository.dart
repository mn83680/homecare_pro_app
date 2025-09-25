import '../entities/ServiceEntity.dart';

abstract class ServicesRepository {
  Future<List<ServiceEntity>> getServices();
}