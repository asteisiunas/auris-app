import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_providers.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: authState.maybeWhen(
          loading: () => const CircularProgressIndicator(),
          orElse: () => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => ref.read(authControllerProvider.notifier).loginWithGoogle(),
                child: const Text('Sign in with Google'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // Facebook login implementation would go here similarly
                },
                child: const Text('Sign in with Facebook'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
