import 'package:equatable/equatable.dart';
import '../domain/entities/ServiceEntity.dart';

abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<ServiceEntity> services;
  final String? successMessage;

  const ServicesLoaded(this.services, {this.successMessage});

  @override
  List<Object> get props => [services, successMessage ?? ''];
}

class ServicesError extends ServicesState {
  final String message;
  final bool fromDelete;

  const ServicesError(this.message, {this.fromDelete = false});

  @override
  List<Object> get props => [message, fromDelete];
}