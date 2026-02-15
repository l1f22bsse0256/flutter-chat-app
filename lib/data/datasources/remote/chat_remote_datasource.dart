import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/message.dart';

abstract class ChatRemoteDataSource {
  Future<void> sendMessage(Message message);
  Stream<List<Message>> listenMessages(String chatId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final FirebaseFirestore firestore;

  ChatRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> sendMessage(Message message) async {
    await firestore
        .collection('chats')
        .doc(message.chatId)
        .collection('messages')
        .add(message.toMap());
  }

  @override
  Stream<List<Message>> listenMessages(String chatId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp')
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Message.fromMap(doc.data())).toList());
  }
}
