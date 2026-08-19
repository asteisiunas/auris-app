import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/match.dart';
import '../entities/player_performance.dart';

abstract class MatchRepository {
  Future<Either<Failure, List<Match>>> getMatches();
  Future<Either<Failure, Match>> getMatchById(String id);
  Future<Either<Failure, void>> createMatch(Match match);
  Future<Either<Failure, void>> updateMatchStats(String matchId, List<PlayerPerformance> stats);
  Future<Either<Failure, void>> addMediaToStat(
    String matchId,
    String playerId,
    String statType,
    String mediaUrl,
  );
}
