import 'package:flutter_riverpod/legacy.dart';

import '../models/user.dart';
import '../repository/user_repository.dart';
import 'user_state.dart';

class UserNotifier extends StateNotifier<UserState> {
  UserNotifier() : super(const UserState()) {
    loadUsers();
  }

  final UserRepository repository = UserRepository();

  Future<void> loadUsers() async {
    state = state.copyWith(isLoading: true);

    final users = await repository.getUsers();

    state = state.copyWith(
      users: users,
      isLoading: false,
    );
  }

  Future<void> addUser(User user) async {
    await repository.addUser(user);
    await loadUsers();
  }

  Future<void> updateUser(User user) async {
    await repository.updateUser(user);
    await loadUsers();
  }

  Future<void> deleteUser(int id) async {
    await repository.deleteUser(id);
    await loadUsers();
  }
}