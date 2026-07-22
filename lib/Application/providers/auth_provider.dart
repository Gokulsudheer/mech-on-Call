import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../Infra/api/repositories/auth_repository.dart';

final authStateProvider = StreamProvider((ref) {
  return AuthRepository.authStateChanges;
});

final currentUserProvider = Provider((ref) {
  return ref.watch(authStateProvider).value;
});
