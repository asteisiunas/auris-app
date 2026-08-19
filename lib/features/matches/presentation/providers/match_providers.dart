import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/injection.dart';
import '../../domain/entities/match.dart';
import '../../domain/repositories/match_repository.dart';

part 'match_providers.g.dart';

@riverpod
Future<List<Match>> matches(MatchesRef ref) async {
  final repository = getIt<MatchRepository>();
  final result = await repository.getMatches();
  return result.fold(
    (failure) => throw Exception('Failed to fetch matches'),
    (matches) => matches,
  );
}

@riverpod
class MatchController extends _$MatchController {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<void> addMatch(Match match) async {
    state = const AsyncValue.loading();
    final repository = getIt<MatchRepository>();
    final result = await repository.createMatch(match);
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (_) {
        state = const AsyncValue.data(null);
        ref.invalidate(matchesProvider);
      },
    );
  }
}
