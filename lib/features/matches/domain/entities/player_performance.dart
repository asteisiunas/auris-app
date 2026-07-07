import 'package:equatable/equatable.dart';

class PlayerPerformance extends Equatable {
  final String playerId;
  final String playerName;
  final int points;
  final int rebounds;
  final int assists;
  final int fouls;
  final int minutesPlayed;
  final int efficiency;
  // Map to store custom links to media for specific stats
  // Example: {'points': 'https://firebasestorage.../video1.mp4'}
  final Map<String, String> mediaLinks;

  const PlayerPerformance({
    required this.playerId,
    required this.playerName,
    this.points = 0,
    this.rebounds = 0,
    this.assists = 0,
    this.fouls = 0,
    this.minutesPlayed = 0,
    this.efficiency = 0,
    this.mediaLinks = const {},
  });

  @override
  List<Object?> get props => [
        playerId,
        playerName,
        points,
        rebounds,
        assists,
        fouls,
        minutesPlayed,
        efficiency,
        mediaLinks,
      ];
}
