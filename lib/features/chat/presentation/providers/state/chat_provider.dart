import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../data/models/message_model.dart';
import '../../../data/repositories/chat_repository.dart';
import 'chat_history_provider.dart';
import '../di/chat_repository_provider.dart';

final chatProvider = StateNotifierProvider.family<ChatNotifier, List<MessageModel>, String>(
      (ref, userName) {
    final repository = ref.watch(chatRepositoryProvider);
    final historyNotifier = ref.read(chatHistoryProvider.notifier);
    return ChatNotifier(repository, historyNotifier, userName);
  },
);

class ChatNotifier extends StateNotifier<List<MessageModel>> {
  final ChatRepository repository;
  final ChatHistoryNotifier historyNotifier;
  final String userName;

  ChatNotifier(this.repository, this.historyNotifier, this.userName) : super([]);

  Future<void> sendMessage(String text, {required String userInitial, required bool isOnline}) async {
    if (text.trim().isEmpty) return;

    final userMessage = MessageModel(
      text: text,
      type: MessageType.sender,
      time: DateTime.now(),
    );

    state = [...state, userMessage];


    historyNotifier.updateChatHistory(
      userName: userName,
      userInitial: userInitial,
      lastMessage: text,
      isOnline: isOnline,
    );

    try {
      print("Call1 - Sending message and waiting for response");
      final responseText = await repository.getReceiverMessage();
      print("Call3 - Response received: $responseText");

      final receiverMessage = MessageModel(
        text: responseText,
        type: MessageType.receiver,
        time: DateTime.now(),
      );

      state = [...state, receiverMessage];

      historyNotifier.updateChatHistory(
        userName: userName,
        userInitial: userInitial,
        lastMessage: responseText,
        isOnline: isOnline,
      );
    } catch (e) {
      print("Error getting receiver message: $e");
      final errorMessage = MessageModel(
        text: "Sorry, I couldn't respond. Please try again.",
        type: MessageType.receiver,
        time: DateTime.now(),
      );
      state = [...state, errorMessage];

      historyNotifier.updateChatHistory(
        userName: userName,
        userInitial: userInitial,
        lastMessage: "Error: Message failed",
        isOnline: isOnline,
      );
    }
  }

  void receiveMessage(String text) {
    final message = MessageModel(
      text: text,
      type: MessageType.receiver,
      time: DateTime.now(),
    );

    state = [...state, message];
  }
}