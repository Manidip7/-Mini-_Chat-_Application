class ChatHistoryModel {
  final String userName;
  final String userInitial;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isOnline;
  final int unreadCount;

  ChatHistoryModel({
    required this.userName,
    required this.userInitial,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.isOnline,
    this.unreadCount = 0,
  });

  ChatHistoryModel copyWith({
    String? userName,
    String? userInitial,
    String? lastMessage,
    DateTime? lastMessageTime,
    bool? isOnline,
    int? unreadCount,
  }) {
    return ChatHistoryModel(
      userName: userName ?? this.userName,
      userInitial: userInitial ?? this.userInitial,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      isOnline: isOnline ?? this.isOnline,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}