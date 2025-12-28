import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/features/admin/domain/entities/admin_user_entity.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_user_repository.dart';
import 'admin_user_state.dart';

class AdminUserCubit extends Cubit<AdminUserState> {
  final AdminUserRepository _repository;

  AdminUserCubit(this._repository) : super(const AdminUserInitial());

  Future<void> loadAllUsers() async {
    emit(const AdminUserLoading());
    final result = await _repository.getAllUsers();
    result.fold(
      (error) => emit(AdminUserError(error)),
      (users) => emit(AdminUserLoaded(users)),
    );
  }

  Future<void> getUserById(int id) async {
    emit(const AdminUserLoading());
    final result = await _repository.getUserById(id);
    result.fold(
      (error) => emit(AdminUserError(error)),
      (user) {
        // Update the user in the list if loaded
        if (state is AdminUserLoaded) {
          final currentState = state as AdminUserLoaded;
          final updatedUsers = currentState.users.map((u) {
            return u.id == id ? user : u;
          }).toList();
          emit(AdminUserLoaded(updatedUsers));
        }
      },
    );
  }

  Future<void> createUser(AdminUserEntity user) async {
    final result = await _repository.createUser(user);
    result.fold(
      (error) => emit(AdminUserError(error)),
      (createdUser) {
        emit(AdminUserCreated(createdUser));
        loadAllUsers();
      },
    );
  }

  Future<void> updateUser(int id, AdminUserEntity user) async {
    final result = await _repository.updateUser(id, user);
    result.fold(
      (error) => emit(AdminUserError(error)),
      (updatedUser) {
        emit(AdminUserUpdated(updatedUser));
        loadAllUsers();
      },
    );
  }

  Future<void> deleteUser(int id) async {
    final result = await _repository.deleteUser(id);
    result.fold(
      (error) => emit(AdminUserError(error)),
      (_) {
        emit(AdminUserDeleted(id));
        loadAllUsers();
      },
    );
  }
}

