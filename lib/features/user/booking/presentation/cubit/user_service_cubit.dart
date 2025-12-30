import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/user_service_repository.dart';
import 'user_service_state.dart';

class UserServiceCubit extends Cubit<UserServiceState> {
  final UserServiceRepository _repository;

  UserServiceCubit(this._repository) : super(UserServiceInitial());

  Future<void> loadUserServices() async {
    emit(UserServiceLoading());
    final result = await _repository.getUserServices();
    result.fold(
      (error) => emit(UserServiceError(error)),
      (services) => emit(UserServiceLoaded(services)),
    );
  }
}

