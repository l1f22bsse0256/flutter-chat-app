import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/di/injection_container.dart';
import '../../domain/usecases/fetch_users.dart';
import '../../data/models/app_user.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoaded extends HomeState {
  final List<AppUser> users;
  HomeLoaded(this.users);
}

class HomeCubit extends Cubit<HomeState> {
  final FetchUsers _fetchUsers = sl<FetchUsers>();

  HomeCubit() : super(HomeInitial());

  Future<void> loadUsers() async {
    final users = await _fetchUsers();
    emit(HomeLoaded(users));
  }
}
