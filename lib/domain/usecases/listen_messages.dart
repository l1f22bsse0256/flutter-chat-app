import '../repositories/chat_repository.dart';
import '../../data/models/message.dart';

class ListenMessages {
  final ChatRepository repository;

  ListenMessages(this.repository);

  Stream<List<Message>> call(String chatId) {
    return repository.listenMessages(chatId);
  }
}
