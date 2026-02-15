import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<void> login({required String email, required String password}) {
    return remote.login(email, password);
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) {
    return remote.signUp(name, email, password);
  }

  @override
  Future<void> logout() {
    return remote.logout();
  }
}
