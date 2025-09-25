// lib/features/requests/new_request/presentation/cubit/new_request_state.dart

part of 'new_request_cubit.dart';

@immutable
abstract class NewRequestState {}

class NewRequestInitial extends NewRequestState {}

class NewRequestLoading extends NewRequestState {}

class NewRequestSuccess extends NewRequestState {
  final ServiceRequest newRequest;
  NewRequestSuccess({required this.newRequest});
}

class NewRequestError extends NewRequestState {
  final String message;
  NewRequestError({required this.message});
}