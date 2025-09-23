import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/usecases/get_my_service_requests.dart';
import '../domain/entities/service_request.dart';
import 'my_requests_state.dart';

class MyRequestsCubit extends Cubit<MyRequestsState> {
  final GetMyServiceRequests getMyServiceRequests;

  MyRequestsCubit({required this.getMyServiceRequests})
      : super(MyRequestsInitial());

  Future<void> fetchMyRequests() async {
    emit(MyRequestsLoading());
    try {
      final requests = await getMyServiceRequests();
      // requests أصلاً List<ServiceRequest>
      emit(MyRequestsLoaded(requests));
    } catch (e) {
      emit(MyRequestsError(e.toString()));
    }
  }
}
