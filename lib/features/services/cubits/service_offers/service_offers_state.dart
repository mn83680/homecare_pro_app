import 'package:equatable/equatable.dart';
import '../../data/models/service_offer.dart';

abstract class ServiceOffersState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServiceOffersInitial extends ServiceOffersState {}

class ServiceOffersLoading extends ServiceOffersState {}

class ServiceOffersLoaded extends ServiceOffersState {
  final List<ServiceOffer> offers;

  ServiceOffersLoaded(this.offers);

  @override
  List<Object?> get props => [offers];
}

class ServiceOffersError extends ServiceOffersState {
  final String message;

  ServiceOffersError(this.message);

  @override
  List<Object?> get props => [message];
}