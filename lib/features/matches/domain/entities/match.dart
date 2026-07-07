import 'package:equatable/equatable.dart';
import 'player_performance.dart';

class Match extends Equatable {
  final String id;
  final String opponentName;
  final DateTime date;
  final String location;
  final int ourScore;
  final int opponentScore;
  final List<PlayerPerformance> stats;
  final List<String> matchMediaUrls; // General match photos/videos

  const Match({
    required this.id,
    required this.opponentName,
    required this.date,
    this.location = '',
    this.ourScore = 0,
    this.opponentScore = 0,
    this.stats = const [],
    this.matchMediaUrls = const [],
  });

  @override
  List<Object?> get props => [
        id,
        opponentName,
        date,
        location,
        ourScore,
        opponentScore,
        stats,
        matchMediaUrls,
      ];
}
