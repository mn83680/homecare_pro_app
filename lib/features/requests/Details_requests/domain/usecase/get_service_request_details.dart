// lib/features/requests/Details_requests/domain/usecases/get_service_request_details.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/usecases/usecases.dart';
import '../entities/service_request_details.dart';
import '../repositories/service_request_details_repository.dart';

class GetServiceRequestDetails implements UseCase<ServiceRequestDetails, int> {
  final ServiceRequestDetailsRepository repository;

  GetServiceRequestDetails(this.repository);

  @override
  Future<Either<Failure, ServiceRequestDetails>> call(int params) {
    return repository.getServiceRequestDetails(params);
  }
}