import '../models/user.dart';

class UserState {
  final List<User> users;
  final bool isLoading;

  const UserState({
    this.users = const [],
    this.isLoading = false,
  });

  UserState copyWith({
    List<User>? users,
    bool? isLoading,
  }) {
    return UserState(
      users: users ?? this.users,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}