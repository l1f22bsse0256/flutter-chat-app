import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/app_user.dart';

abstract class UserRemoteDataSource {
  Future<List<AppUser>> fetchUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final FirebaseFirestore firestore;

  UserRemoteDataSourceImpl(this.firestore);

  @override
  Future<List<AppUser>> fetchUsers() async {
    final snapshot = await firestore.collection('users').get();

    return snapshot.docs.map((doc) => AppUser.fromMap(doc.data())).toList();
  }
}
