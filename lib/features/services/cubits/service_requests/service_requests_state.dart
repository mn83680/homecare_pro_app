import 'package:equatable/equatable.dart';
import '../../data/models/service_request.dart';

abstract class ServiceRequestsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServiceRequestsInitial extends ServiceRequestsState {}

class ServiceRequestsLoading extends ServiceRequestsState {}

class ServiceRequestsLoaded extends ServiceRequestsState {
  final List<ServiceRequest> requests;

  ServiceRequestsLoaded(this.requests);

  @override
  List<Object?> get props => [requests];
}

class ServiceRequestDetailLoaded extends ServiceRequestsState {
  final ServiceRequest request;

  ServiceRequestDetailLoaded(this.request);

  @override
  List<Object?> get props => [request];
}

class ServiceRequestCreated extends ServiceRequestsState {
  final ServiceRequest request;

  ServiceRequestCreated(this.request);

  @override
  List<Object?> get props => [request];
}

class ServiceRequestsError extends ServiceRequestsState {
  final String message;

  ServiceRequestsError(this.message);

  @override
  List<Object?> get props => [message];
}