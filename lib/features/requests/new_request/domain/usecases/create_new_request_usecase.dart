import '../../../my_requests/domain/entities/service_request.dart';
import '../../data/models/new_request_model.dart';
import '../repositories/new_request_repository.dart';

class CreateNewRequestUseCase {
  final NewRequestRepository repository;

  CreateNewRequestUseCase({required this.repository});

  Future<ServiceRequest> call(NewRequestModel request) async {
    return await repository.createNewRequest(request);
  }
}
