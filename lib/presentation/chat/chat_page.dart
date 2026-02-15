import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/app_user.dart';
import '../../data/models/message.dart';
import 'chat_cubit.dart';

class ChatPage extends StatelessWidget {
  final AppUser receiverUser;

  ChatPage({super.key, required this.receiverUser});

  final messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatId = receiverUser.id;

    context.read<ChatCubit>().listen(chatId);

    return Scaffold(
      appBar: AppBar(title: Text(receiverUser.name)),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, List<Message>>(
              builder: (context, messages) {
                return ListView(
                  children: messages
                      .map((msg) => ListTile(title: Text(msg.content)))
                      .toList(),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(controller: messageController),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final message = Message(
                    id: '',
                    chatId: chatId,
                    senderId: 'me',
                    receiverId: receiverUser.id,
                    content: messageController.text,
                    timestamp: DateTime.now(),
                  );
                  context.read<ChatCubit>().send(message);
                  messageController.clear();
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
