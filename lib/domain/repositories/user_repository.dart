import '../../data/models/app_user.dart';

abstract class UserRepository {
  Future<List<AppUser>> fetchUsers();
}
