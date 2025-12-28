import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/features/admin/domain/entities/admin_service_entites.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_service_repository.dart';
import 'admin_service_state.dart';

class AdminServiceCubit extends Cubit<AdminServiceState> {
  final AdminServiceRepository _repository;

  AdminServiceCubit(this._repository) : super(const AdminServiceInitial());

  Future<void> loadAllServices() async {
    emit(const AdminServiceLoading());
    final result = await _repository.getAllServices();
    result.fold(
      (error) => emit(AdminServiceError(error)),
      (services) => emit(AdminServiceLoaded(services)),
    );
  }

  Future<void> getServiceById(int id) async {
    emit(const AdminServiceLoading());
    final result = await _repository.getServiceById(id);
    result.fold(
      (error) => emit(AdminServiceError(error)),
      (service) {
        // Update the service in the list if loaded
        if (state is AdminServiceLoaded) {
          final currentState = state as AdminServiceLoaded;
          final updatedServices = currentState.services.map((s) {
            return s.id == id ? service : s;
          }).toList();
          emit(AdminServiceLoaded(updatedServices));
        }
      },
    );
  }

  Future<void> createService(ServiceEntity service) async {
    final result = await _repository.createService(service);
    result.fold(
      (error) => emit(AdminServiceError(error)),
      (createdService) {
        emit(AdminServiceCreated(createdService));
        loadAllServices();
      },
    );
  }

  Future<void> updateService(int id, ServiceEntity service) async {
    final result = await _repository.updateService(id, service);
    result.fold(
      (error) => emit(AdminServiceError(error)),
      (updatedService) {
        emit(AdminServiceUpdated(updatedService));
        loadAllServices();
      },
    );
  }

  Future<void> deleteService(int id) async {
    final result = await _repository.deleteService(id);
    result.fold(
      (error) => emit(AdminServiceError(error)),
      (_) {
        emit(AdminServiceDeleted(id));
        loadAllServices();
      },
    );
  }
}

