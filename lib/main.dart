import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'Infra/api/client/firebase_client.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseClient.initialize();

  runApp(
    const ProviderScope(
      child: MechoncallApp(),
    ),
  );
}
