import 'package:dartz/dartz.dart';
import '../../../../../core/errors/Failure.dart';
import '../entities/service_request_details.dart';

abstract class ServiceRequestDetailsRepository {
  Future<Either<Failure, ServiceRequestDetails>> getServiceRequestDetails(int id);
}