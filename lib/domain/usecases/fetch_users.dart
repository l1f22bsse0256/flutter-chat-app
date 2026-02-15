import '../repositories/user_repository.dart';
import '../../data/models/app_user.dart';

class FetchUsers {
  final UserRepository repository;

  FetchUsers(this.repository);

  Future<List<AppUser>> call() {
    return repository.fetchUsers();
  }
}
