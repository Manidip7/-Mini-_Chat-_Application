import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import '../providers/state/users_provider.dart';

class AddUserDialog extends ConsumerWidget {
  const AddUserDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: const Text(
        "Add User",
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      content: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: "Name",
          hintText: "Enter user name",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            "Cancel",
            style: TextStyle(color: Colors.grey),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5B7FFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            if (controller.text.isNotEmpty) {
              final newUser = UserModel(
                controller.text,
                status: 'Online',
                isOnline: true,
              );

              ref.read(usersProvider.notifier).addUser(newUser);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${controller.text} added successfully"),
                  backgroundColor: const Color(0xFF00D632),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
              Navigator.pop(context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Please enter a name"),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }
          },
          child: const Text("Add"),
        ),
      ],
    );
  }
}