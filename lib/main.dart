import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/di/injection.dart';
import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/providers/auth_providers.dart';

import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/providers/auth_providers.dart';
import 'features/matches/presentation/pages/matches_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (kDebugMode) {
    try {
      // Connect to emulators
      // We use localhost because from the browser's perspective 
      // the emulators are running on the host machine.
      await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
      FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
      print('Connected to Firebase Emulators');
    } catch (e) {
      print('Error connecting to Firebase Emulators: $e');
    }
  }

  // Initialize Dependency Injection
  configureDependencies();

  runApp(
    const ProviderScope(
      child: AurisBasketballApp(),
    ),
  );
}

class AurisBasketballApp extends ConsumerWidget {
  const AurisBasketballApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'Auris Basketball',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: userAsync.when(
        data: (user) => user != null ? const MatchesPage() : const LoginPage(),
        loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (err, stack) => Scaffold(body: Center(child: Text('Error: $err'))),
      ),
    );
  }
}
