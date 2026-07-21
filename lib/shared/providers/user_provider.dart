import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_model.dart';

class UserNotifier extends StateNotifier<UserModel> {
  UserNotifier()
      : super(
          const UserModel(
            name: 'Gokul',
            email: 'gokul.mech@example.com',
            phone: '+91 98765 43210',
          ),
        );

  void updateProfile(UserModel updated) {
    state = updated;
  }
}

final userProvider =
    StateNotifierProvider<UserNotifier, UserModel>((ref) {
  return UserNotifier();
});
