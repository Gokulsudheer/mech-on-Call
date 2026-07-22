import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../Infra/api/models/user_model.dart';
import 'auth_provider.dart';

class UserNotifier extends StateNotifier<UserModel> {
  UserNotifier()
      : super(
          const UserModel(
            name: '',
            email: '',
            phone: '',
          ),
        );

  void updateProfile(UserModel updated) {
    state = updated;
  }

  void hydrateFromFirebase(UserModel user) {
    state = user;
  }
}

final userProvider =
    StateNotifierProvider<UserNotifier, UserModel>((ref) {
  final notifier = UserNotifier();
  final firebaseUser = ref.watch(currentUserProvider);

  if (firebaseUser != null) {
    notifier.hydrateFromFirebase(
      UserModel(
        name: firebaseUser.displayName ?? '',
        email: firebaseUser.email ?? '',
        phone: firebaseUser.phoneNumber ?? '',
      ),
    );
  }

  return notifier;
});
