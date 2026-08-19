import '../../domain/entities/player_performance.dart';

class PlayerPerformanceModel extends PlayerPerformance {
  const PlayerPerformanceModel({
    required super.playerId,
    required super.playerName,
    super.points,
    super.rebounds,
    super.assists,
    super.fouls,
    super.minutesPlayed,
    super.efficiency,
    super.mediaLinks,
  });

  Map<String, dynamic> toJson() {
    return {
      'playerId': playerId,
      'playerName': playerName,
      'points': points,
      'rebounds': rebounds,
      'assists': assists,
      'fouls': fouls,
      'minutesPlayed': minutesPlayed,
      'efficiency': efficiency,
      'mediaLinks': mediaLinks,
    };
  }

  factory PlayerPerformanceModel.fromJson(Map<String, dynamic> json) {
    return PlayerPerformanceModel(
      playerId: json['playerId'] as String,
      playerName: json['playerName'] as String,
      points: json['points'] as int? ?? 0,
      rebounds: json['rebounds'] as int? ?? 0,
      assists: json['assists'] as int? ?? 0,
      fouls: json['fouls'] as int? ?? 0,
      minutesPlayed: json['minutesPlayed'] as int? ?? 0,
      efficiency: json['efficiency'] as int? ?? 0,
      mediaLinks: Map<String, String>.from(json['mediaLinks'] as Map? ?? {}),
    );
  }

  factory PlayerPerformanceModel.fromEntity(PlayerPerformance entity) {
    return PlayerPerformanceModel(
      playerId: entity.playerId,
      playerName: entity.playerName,
      points: entity.points,
      rebounds: entity.rebounds,
      assists: entity.assists,
      fouls: entity.fouls,
      minutesPlayed: entity.minutesPlayed,
      efficiency: entity.efficiency,
      mediaLinks: entity.mediaLinks,
    );
  }
}
