import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../my_requests/domain/entities/service_request.dart';
import '../data/models/new_request_model.dart';
import '../domain/usecases/create_new_request_usecase.dart';

part 'new_request_state.dart';

class NewRequestCubit extends Cubit<NewRequestState> {
  final CreateNewRequestUseCase createNewRequestUseCase;

  NewRequestCubit({required this.createNewRequestUseCase}) : super(NewRequestInitial());

  Future<void> createNewRequest({
    required int customerId,
    required String serviceType,
    required String city,
    required String region,
    required String description,
    required String budgetType, // 'fixed' | 'hourly'
    String? additionalInfo,
    List<String>? flexibleScheduleDays,
    double? fixedPriceOffer,
    double? hourlyRateOffer,
    String? preferredDate,
    String? preferredTime,
  }) async {
    emit(NewRequestLoading());
    try {
      final request = NewRequestModel(
        customerId: customerId,
        serviceType: serviceType,
        city: city,
        region: region,
        description: description,
        budgetType: budgetType,
        additionalInfo: additionalInfo,
        flexibleScheduleDays: flexibleScheduleDays,
        fixedPriceOffer: fixedPriceOffer,
        hourlyRateOffer: hourlyRateOffer,
        preferredDate: preferredDate,
        preferredTime: preferredTime,
      );

      final ServiceRequest newRequest = await createNewRequestUseCase.call(request);
      emit(NewRequestSuccess(newRequest: newRequest));
    } catch (e) {
      emit(NewRequestError(message: e.toString()));
    }
  }
}
