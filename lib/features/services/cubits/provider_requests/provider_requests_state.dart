import 'package:equatable/equatable.dart';
import '../../data/models/service_request.dart';

abstract class ProviderRequestsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProviderRequestsInitial extends ProviderRequestsState {}

class ProviderRequestsLoading extends ProviderRequestsState {}

class ProviderRequestsLoaded extends ProviderRequestsState {
  final List<ServiceRequest_Services> requests;

  ProviderRequestsLoaded(this.requests);

  @override
  List<Object?> get props => [requests];
}

class ProviderRequestsError extends ProviderRequestsState {
  final String message;

  ProviderRequestsError(this.message);

  @override
  List<Object?> get props => [message];
}