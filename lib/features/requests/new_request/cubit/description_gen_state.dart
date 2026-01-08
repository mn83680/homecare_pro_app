// lib/features/requests/new_request/cubit/description_gen_state.dart
import 'package:equatable/equatable.dart';

abstract class DescriptionGenState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DescriptionGenIdle extends DescriptionGenState {}

class DescriptionGenLoading extends DescriptionGenState {}

class DescriptionGenSuccess extends DescriptionGenState {
  final String description;
  final String? warning;
  DescriptionGenSuccess(this.description, {this.warning});

  @override
  List<Object?> get props => [description, warning];
}

class DescriptionGenError extends DescriptionGenState {
  final String message;
  DescriptionGenError(this.message);

  @override
  List<Object?> get props => [message];
}
