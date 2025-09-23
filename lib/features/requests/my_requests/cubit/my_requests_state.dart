import 'package:equatable/equatable.dart';

import '../domain/entities/service_request.dart';

// هام: استيراد الـ Entity من طبقة الـ Domain

abstract class MyRequestsState extends Equatable {
  const MyRequestsState();

  @override
  List<Object> get props => [];
}

class MyRequestsInitial extends MyRequestsState {}

class MyRequestsLoading extends MyRequestsState {}

class MyRequestsLoaded extends MyRequestsState {
  final List<ServiceRequest> requests;

  const MyRequestsLoaded(this.requests);

  @override
  List<Object> get props => [requests];
}

class MyRequestsError extends MyRequestsState {
  final String message;

  const MyRequestsError(this.message);

  @override
  List<Object> get props => [message];
}