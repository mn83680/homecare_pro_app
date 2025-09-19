import 'package:equatable/equatable.dart';
import '../../data/models/service_category.dart';

abstract class ServiceCategoriesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServiceCategoriesInitial extends ServiceCategoriesState {}

class ServiceCategoriesLoading extends ServiceCategoriesState {}

class ServiceCategoriesLoaded extends ServiceCategoriesState {
  final List<ServiceCategory> categories;

  ServiceCategoriesLoaded(this.categories);

  @override
  List<Object?> get props => [categories];
}

class ServiceCategoriesError extends ServiceCategoriesState {
  final String message;

  ServiceCategoriesError(this.message);

  @override
  List<Object?> get props => [message];
}