import 'package:booking_app/features/admin/domain/entities/admin_service_entites.dart';
import 'package:equatable/equatable.dart';

abstract class AdminServiceState extends Equatable {
  const AdminServiceState();

  @override
  List<Object?> get props => [];
}

class AdminServiceInitial extends AdminServiceState {
  const AdminServiceInitial();
}

class AdminServiceLoading extends AdminServiceState {
  const AdminServiceLoading();
}

class AdminServiceLoaded extends AdminServiceState {
  final List<ServiceEntity> services;

  const AdminServiceLoaded(this.services);

  @override
  List<Object?> get props => [services];
}

class AdminServiceError extends AdminServiceState {
  final String message;

  const AdminServiceError(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminServiceCreated extends AdminServiceState {
  final ServiceEntity service;

  const AdminServiceCreated(this.service);

  @override
  List<Object?> get props => [service];
}

class AdminServiceUpdated extends AdminServiceState {
  final ServiceEntity service;

  const AdminServiceUpdated(this.service);

  @override
  List<Object?> get props => [service];
}

class AdminServiceDeleted extends AdminServiceState {
  final int serviceId;

  const AdminServiceDeleted(this.serviceId);

  @override
  List<Object?> get props => [serviceId];
}

