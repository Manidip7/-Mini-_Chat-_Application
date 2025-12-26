import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../data/models/chat_history_model.dart';


final chatHistoryProvider = StateNotifierProvider<ChatHistoryNotifier, List<ChatHistoryModel>>(
      (ref) => ChatHistoryNotifier(),
);

class ChatHistoryNotifier extends StateNotifier<List<ChatHistoryModel>> {
  ChatHistoryNotifier() : super([]);

  void updateChatHistory({
    required String userName,
    required String userInitial,
    required String lastMessage,
    required bool isOnline,
  }) {
    final existingIndex = state.indexWhere((chat) => chat.userName == userName);

    if (existingIndex != -1) {
      final updatedChat = state[existingIndex].copyWith(
        lastMessage: lastMessage,
        lastMessageTime: DateTime.now(),
        isOnline: isOnline,
      );

      final newState = [...state];
      newState[existingIndex] = updatedChat;

      newState.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));

      state = newState;
    } else {
      final newChat = ChatHistoryModel(
        userName: userName,
        userInitial: userInitial,
        lastMessage: lastMessage,
        lastMessageTime: DateTime.now(),
        isOnline: isOnline,
      );

      state = [newChat, ...state];
    }
  }

  void markAsRead(String userName) {
    final existingIndex = state.indexWhere((chat) => chat.userName == userName);

    if (existingIndex != -1) {
      final updatedChat = state[existingIndex].copyWith(unreadCount: 0);
      final newState = [...state];
      newState[existingIndex] = updatedChat;
      state = newState;
    }
  }

  void deleteChat(String userName) {
    state = state.where((chat) => chat.userName != userName).toList();
  }
}