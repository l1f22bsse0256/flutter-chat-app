import 'package:objectbox/objectbox.dart';

@Entity()
class UserEntity {
  @Id()
  int id = 0;

  String uid;
  String name;
  String email;
  DateTime createdAt;

  UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    required this.createdAt,
  });
}
