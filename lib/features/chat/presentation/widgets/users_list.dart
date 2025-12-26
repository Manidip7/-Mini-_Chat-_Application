import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/state/users_provider.dart';
import '../screens/chat_screen.dart';

class UsersList extends ConsumerWidget {
  const UsersList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(usersProvider);

    return Container(
      color: const Color(0xFFF8F9FA),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 4),
        itemCount: users.length,
        itemBuilder: (_, i) {
          final user = users[i];
          return _buildUserTile(context, user);
        },
      ),
    );
  }

  Widget _buildUserTile(BuildContext context, user) {
    final colors = [
      const Color(0xFF7C5CFF),
      const Color(0xFF5B7FFF),
      const Color(0xFF9B59FF),
      const Color(0xFF6B8CFF),
      const Color(0xFF8B6CFF),
      const Color(0xFF7B5FFF),
      const Color(0xFF9C6AFF),
      const Color(0xFF6D7EFF),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: colors[user.name.hashCode % colors.length],
              child: Text(
                user.initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (user.isOnline)
              Positioned(
                right: 2,
                bottom: 2,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          user.name,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xFF212121),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            user.status,
            style: TextStyle(
              fontSize: 14,
              color: user.isOnline
                  ? const Color(0xFF4CAF50)
                  : const Color(0xFF9E9E9E),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ChatScreen(user: user),
            ),
          );
        },
      ),
    );
  }
}