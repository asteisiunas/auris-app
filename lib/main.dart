import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Dependency Injection
  configureDependencies();

  // NOTE: Firebase initialization is commented out until configuration files
  // (google-services.json / GoogleService-Info.plist) are added.
  /*
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  */

  runApp(
    const ProviderScope(
      child: AurisBasketballApp(),
    ),
  );
}

class AurisBasketballApp extends StatelessWidget {
  const AurisBasketballApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auris Basketball',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Auris Basketball App - Initialized'),
        ),
      ),
    );
  }
}
