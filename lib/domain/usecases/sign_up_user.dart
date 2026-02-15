import '../repositories/auth_repository.dart';

class SignUpUser {
  final AuthRepository repository;

  SignUpUser(this.repository);

  Future<void> call(String name, String email, String password) {
    return repository.signUp(
      name: name,
      email: email,
      password: password,
    );
  }
}
