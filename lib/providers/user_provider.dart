import 'package:flutter_riverpod/legacy.dart';

import '../viewmodels/user_notifier.dart';
import '../viewmodels/user_state.dart';

final userProvider =
StateNotifierProvider<UserNotifier, UserState>(
      (ref) => UserNotifier(),
);