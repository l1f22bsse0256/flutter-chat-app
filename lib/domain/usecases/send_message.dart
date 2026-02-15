import '../repositories/chat_repository.dart';
import '../../data/models/message.dart';

class SendMessage {
  final ChatRepository repository;

  SendMessage(this.repository);

  Future<void> call(Message message) {
    return repository.sendMessage(message);
  }
}
