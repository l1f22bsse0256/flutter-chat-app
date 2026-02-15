import 'package:objectbox/objectbox.dart';

@Entity()
class MessageEntity {
  @Id()
  int id = 0;

  String senderId;
  String receiverId;
  String text;
  DateTime timestamp;
  bool isSynced;

  MessageEntity({
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.timestamp,
    required this.isSynced,
  });
}
