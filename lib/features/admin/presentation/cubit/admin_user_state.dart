import 'package:booking_app/features/admin/domain/entities/admin_user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class AdminUserState extends Equatable {
  const AdminUserState();

  @override
  List<Object?> get props => [];
}

class AdminUserInitial extends AdminUserState {
  const AdminUserInitial();
}

class AdminUserLoading extends AdminUserState {
  const AdminUserLoading();
}

class AdminUserLoaded extends AdminUserState {
  final List<AdminUserEntity> users;

  const AdminUserLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

class AdminUserError extends AdminUserState {
  final String message;

  const AdminUserError(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminUserCreated extends AdminUserState {
  final AdminUserEntity user;

  const AdminUserCreated(this.user);

  @override
  List<Object?> get props => [user];
}

class AdminUserUpdated extends AdminUserState {
  final AdminUserEntity user;

  const AdminUserUpdated(this.user);

  @override
  List<Object?> get props => [user];
}

class AdminUserDeleted extends AdminUserState {
  final int userId;

  const AdminUserDeleted(this.userId);

  @override
  List<Object?> get props => [userId];
}

