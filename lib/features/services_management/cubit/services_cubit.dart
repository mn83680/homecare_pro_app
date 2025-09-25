import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/ServiceEntity.dart';
import '../domain/usecases/get_services.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final GetServicesUseCase getServicesUseCase;

  List<ServiceEntity> _services = [];

  ServicesCubit({
    required this.getServicesUseCase,
  }) : super(ServicesInitial());

  Future<void> fetchServices() async {
    emit(ServicesLoading());
    try {
      final services = await getServicesUseCase();
      _services = services;
      emit(ServicesLoaded(services));
    } catch (e) {
      emit(ServicesError("Failed to fetch services: ${e.toString()}"));
    }
  }


}
