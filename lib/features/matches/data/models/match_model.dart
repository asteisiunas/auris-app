import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/match.dart';
import 'player_performance_model.dart';

class MatchModel extends Match {
  const MatchModel({
    required super.id,
    required super.opponentName,
    required super.date,
    super.location,
    super.ourScore,
    super.opponentScore,
    super.stats,
    super.matchMediaUrls,
  });

  Map<String, dynamic> toJson() {
    return {
      'opponentName': opponentName,
      'date': Timestamp.fromDate(date),
      'location': location,
      'ourScore': ourScore,
      'opponentScore': opponentScore,
      'stats': stats
          .map((s) => PlayerPerformanceModel.fromEntity(s).toJson())
          .toList(),
      'matchMediaUrls': matchMediaUrls,
    };
  }

  factory MatchModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MatchModel(
      id: doc.id,
      opponentName: data['opponentName'] as String,
      date: (data['date'] as Timestamp).toDate(),
      location: data['location'] as String? ?? '',
      ourScore: data['ourScore'] as int? ?? 0,
      opponentScore: data['opponentScore'] as int? ?? 0,
      stats: (data['stats'] as List? ?? [])
          .map((s) => PlayerPerformanceModel.fromJson(s as Map<String, dynamic>))
          .toList(),
      matchMediaUrls: List<String>.from(data['matchMediaUrls'] as List? ?? []),
    );
  }

  factory MatchModel.fromEntity(Match entity) {
    return MatchModel(
      id: entity.id,
      opponentName: entity.opponentName,
      date: entity.date,
      location: entity.location,
      ourScore: entity.ourScore,
      opponentScore: entity.opponentScore,
      stats: entity.stats,
      matchMediaUrls: entity.matchMediaUrls,
    );
  }
}
