import 'package:equatable/equatable.dart';
import '../../domain/entities/user_service_entity.dart';

abstract class UserServiceState extends Equatable {
  const UserServiceState();

  @override
  List<Object?> get props => [];
}

class UserServiceInitial extends UserServiceState {
  const UserServiceInitial();
}

class UserServiceLoading extends UserServiceState {
  const UserServiceLoading();
}

class UserServiceLoaded extends UserServiceState {
  final List<UserServiceEntity> services;

  const UserServiceLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class UserServiceError extends UserServiceState {
  final String message;

  const UserServiceError(this.message);

  @override
  List<Object?> get props => [message];
}

