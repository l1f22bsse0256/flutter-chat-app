import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/app_user.dart';

abstract class AuthRemoteDataSource {
  Future<void> login(String email, String password);
  Future<void> signUp(String name, String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl(this.auth, this.firestore);

  @override
  Future<void> login(String email, String password) async {
    await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> signUp(String name, String email, String password) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = AppUser(
      id: credential.user!.uid,
      name: name,
      email: email,
    );

    await firestore.collection('users').doc(user.id).set(user.toMap());
  }

  @override
  Future<void> logout() async {
    await auth.signOut();
  }
}
