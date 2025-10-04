// lib/features/requests/Details_requests/data/repositories/service_request_details_repository_impl.dart
import '../../../../../core/errors/Failure.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../domain/entities/service_request_details.dart';
import '../../domain/repositories/service_request_details_repository.dart';
import '../datasources/service_request_details_remote_data_source.dart';
import 'package:dartz/dartz.dart';

class ServiceRequestDetailsRepositoryImpl implements ServiceRequestDetailsRepository {
  final ServiceRequestDetailsRemoteDataSource remoteDataSource;

  ServiceRequestDetailsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ServiceRequestDetails>> getServiceRequestDetails(int id) async {
    try {
      final requestDetails = await remoteDataSource.getServiceRequestDetails(id);
      return Right(requestDetails);
    } on ServerException {
      return Left(ServerFailure(message: ''));
    }
  }
}