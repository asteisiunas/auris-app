import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/injection.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in_with_google.dart';
import '../../../../core/usecases/usecase.dart';

part 'auth_providers.g.dart';

@riverpod
Stream<User?> authState(AuthStateRef ref) {
  return getIt<AuthRepository>().userStateChanges;
}

@riverpod
class AuthController extends _$AuthController {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<void> loginWithGoogle() async {
    state = const AsyncValue.loading();
    print('Starting Google Login...');
    try {
      final result = await getIt<SignInWithGoogle>()(NoParams());
      result.fold(
        (failure) {
          print('Login Failure: $failure');
          state = AsyncValue.error(failure, StackTrace.current);
        },
        (user) {
          print('Login Success: ${user.email}');
          state = const AsyncValue.data(null);
        },
      );
    } catch (e, stack) {
      print('Login Error: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    final result = await getIt<AuthRepository>().signOut();
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (_) => state = const AsyncValue.data(null),
    );
  }
}
