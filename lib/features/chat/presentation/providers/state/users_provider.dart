import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../data/models/user_model.dart';

final usersProvider = StateNotifierProvider<UsersNotifier, List<UserModel>>((ref) {
  return UsersNotifier();
});

class UsersNotifier extends StateNotifier<List<UserModel>> {
  UsersNotifier()
      : super([
    UserModel('Alice Johnson', status: 'Online', isOnline: true),
    UserModel('Bob Smith', status: '2 min ago', isOnline: false),
    UserModel('Carol Williams', status: 'Online', isOnline: true),
    UserModel('David Brown', status: '1 hour ago', isOnline: false),
    UserModel('Emma Davis', status: 'Online', isOnline: true),
    UserModel('Frank Miller', status: '5 min ago', isOnline: false),
    UserModel('Grace Wilson', status: 'Online', isOnline: true),
    UserModel('Henry Moore', status: 'Online', isOnline: true),
  ]);

  void addUser(UserModel user) {
    state = [...state, user];
  }
}