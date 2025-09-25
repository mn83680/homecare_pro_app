import '../../../my_requests/domain/entities/service_request.dart';
import '../../domain/repositories/new_request_repository.dart';
import '../datasources/new_request_remote_data_source.dart';
import '../models/new_request_model.dart';

class NewRequestRepositoryImpl implements NewRequestRepository {
  final NewRequestRemoteDataSource remoteDataSource;

  NewRequestRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ServiceRequest> createNewRequest(NewRequestModel request) async {
    return await remoteDataSource.createNewRequest(request);
  }
}
