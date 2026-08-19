import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/match.dart';
import '../../domain/entities/player_performance.dart';
import '../../domain/repositories/match_repository.dart';
import '../models/match_model.dart';
import '../models/player_performance_model.dart';

@LazySingleton(as: MatchRepository)
class FirebaseMatchRepository implements MatchRepository {
  final FirebaseFirestore _firestore;

  FirebaseMatchRepository(this._firestore);

  @override
  Future<Either<Failure, List<Match>>> getMatches() async {
    try {
      final snapshot = await _firestore
          .collection('matches')
          .orderBy('date', descending: true)
          .get();
      final matches = snapshot.docs.map((doc) => MatchModel.fromFirestore(doc)).toList();
      return Right(matches);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Match>> getMatchById(String id) async {
    try {
      final doc = await _firestore.collection('matches').doc(id).get();
      if (doc.exists) {
        return Right(MatchModel.fromFirestore(doc));
      }
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> createMatch(Match match) async {
    try {
      await _firestore.collection('matches').add(MatchModel.fromEntity(match).toJson());
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateMatchStats(String matchId, List<PlayerPerformance> stats) async {
    try {
      await _firestore.collection('matches').doc(matchId).update({
        'stats': stats.map((s) => PlayerPerformanceModel.fromEntity(s).toJson()).toList(),
      });
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addMediaToStat(
    String matchId,
    String playerId,
    String statType,
    String mediaUrl,
  ) async {
    try {
      final matchResult = await getMatchById(matchId);
      return matchResult.fold(
        (failure) => Left(failure),
        (match) async {
          final updatedStats = match.stats.map((p) {
            if (p.playerId == playerId) {
              final newMediaLinks = Map<String, String>.from(p.mediaLinks);
              newMediaLinks[statType] = mediaUrl;
              return PlayerPerformance(
                playerId: p.playerId,
                playerName: p.playerName,
                points: p.points,
                rebounds: p.rebounds,
                assists: p.assists,
                fouls: p.fouls,
                minutesPlayed: p.minutesPlayed,
                efficiency: p.efficiency,
                mediaLinks: newMediaLinks,
              );
            }
            return p;
          }).toList();

          return await updateMatchStats(matchId, updatedStats);
        },
      );
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
