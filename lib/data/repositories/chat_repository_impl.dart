import '../../domain/repositories/chat_repository.dart';
import '../datasources/remote/chat_remote_datasource.dart';
import '../models/message.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;

  ChatRepositoryImpl(this.remote);

  @override
  Future<void> sendMessage(Message message) {
    return remote.sendMessage(message);
  }

  @override
  Stream<List<Message>> listenMessages(String chatId) {
    return remote.listenMessages(chatId);
  }
}
