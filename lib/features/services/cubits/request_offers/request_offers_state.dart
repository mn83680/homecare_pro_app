import 'package:equatable/equatable.dart';

abstract class RequestOffersState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RequestOffersInitial extends RequestOffersState {}

class RequestOffersLoading extends RequestOffersState {}

class OfferAccepted extends RequestOffersState {}

class RequestOffersError extends RequestOffersState {
  final String message;

  RequestOffersError(this.message);

  @override
  List<Object?> get props => [message];
}