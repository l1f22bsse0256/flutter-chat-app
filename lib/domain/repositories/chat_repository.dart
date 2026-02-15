import '../../data/models/message.dart';

abstract class ChatRepository {
  Future<void> sendMessage(Message message);
  Stream<List<Message>> listenMessages(String chatId);
}
