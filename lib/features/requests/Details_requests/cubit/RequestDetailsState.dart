// lib/features/requests/Details_requests/presentation/cubit/request_details_state.dart
import 'package:equatable/equatable.dart';
import '../domain/entities/service_request_details.dart';

abstract class RequestDetailsState extends Equatable {
  const RequestDetailsState();

  @override
  List<Object> get props => [];
}

class RequestDetailsInitial extends RequestDetailsState {}

class RequestDetailsLoading extends RequestDetailsState {}

class RequestDetailsLoaded extends RequestDetailsState {
  final ServiceRequestDetails requestDetails;

  const RequestDetailsLoaded(this.requestDetails);

  @override
  List<Object> get props => [requestDetails];
}

class RequestDetailsError extends RequestDetailsState {
  final String message;

  const RequestDetailsError(this.message);

  @override
  List<Object> get props => [message];
}