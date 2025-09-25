import 'package:equatable/equatable.dart';

import '../domain/entities/offer.dart';

abstract class OffersState extends Equatable {
  const OffersState();

  @override
  List<Object> get props => [];
}

class OffersInitial extends OffersState {}

class OffersLoading extends OffersState {}

class OffersLoaded extends OffersState {
  final List<Offer> offers;

  const OffersLoaded({required this.offers});

  @override
  List<Object> get props => [offers];
}

class OffersError extends OffersState {
  final String message;

  const OffersError({required this.message});

  @override
  List<Object> get props => [message];
}