import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'service_categories_state.dart';

class ServiceCategoriesCubit extends Cubit<ServiceCategoriesState> {
  final ApiService _apiService;

  ServiceCategoriesCubit(this._apiService) : super(ServiceCategoriesInitial());

  // جلب فئات الخدمات
  Future<void> fetchServiceCategories() async {
    emit(ServiceCategoriesLoading());
    try {
      final categories = await _apiService.getServiceCategories();
      emit(ServiceCategoriesLoaded(categories));
    } catch (e) {
      emit(ServiceCategoriesError(e.toString()));
    }
  }
}