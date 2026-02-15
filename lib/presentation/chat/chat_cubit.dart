import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/di/injection_container.dart';
import '../../domain/usecases/send_message.dart';
import '../../domain/usecases/listen_messages.dart';
import '../../data/models/message.dart';

class ChatCubit extends Cubit<List<Message>> {
  final SendMessage _sendMessage = sl<SendMessage>();
  final ListenMessages _listenMessages = sl<ListenMessages>();

  ChatCubit() : super([]);

  void listen(String chatId) {
    _listenMessages(chatId).listen((messages) {
      emit(messages);
    });
  }

  Future<void> send(Message message) async {
    await _sendMessage(message);
  }
}
