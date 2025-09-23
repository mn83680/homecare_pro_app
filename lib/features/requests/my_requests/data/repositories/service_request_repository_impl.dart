// lib/features/requests/my_requests/data/repositories/service_request_repository_impl.dart

import '../../domain/entities/service_request.dart';
import '../../domain/repositories/service_request_repository.dart';
import '../datasources/service_request_remote_data_source.dart';
import '../../../../../core/errors/exceptions.dart';

class ServiceRequestRepositoryImpl implements ServiceRequestRepository {
  final ServiceRequestRemoteDataSource remoteDataSource;

  ServiceRequestRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ServiceRequest>> getMyServiceRequests() async {
    try {
      final models = await remoteDataSource.getMyServiceRequests();
      // cast to entity (لأن الموديل يرث من الـ entity)
      return models;
    } on ServerException catch (e) {
      throw Exception(e.message);
    }
  }
}
