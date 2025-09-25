import '../../../my_requests/domain/entities/service_request.dart';
import '../../data/models/new_request_model.dart';

abstract class NewRequestRepository {
  Future<ServiceRequest> createNewRequest(NewRequestModel request);
}
