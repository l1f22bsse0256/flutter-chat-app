import '../../models/message.dart';

abstract class ChatLocalDataSource {
  Future<void> cacheMessage(Message message);
  Future<List<Message>> getCachedMessages(String chatId);
}

class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  @override
  Future<void> cacheMessage(Message message) async {}

  @override
  Future<List<Message>> getCachedMessages(String chatId) async {
    return [];
  }
}
