// lib/services/match_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class MatchService {
  final _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getMatchesStream() {
    return _db.collection("matches").snapshots();
  }

  Future<void> addMatch({
    required String team1,
    required String team2,
    required int score1,
    required int score2,
    required bool isLive,
    String? winningTeam,
  }) async {
    await _db.collection("matches").add({
      "team1": team1,
      "team2": team2,
      "score1": score1,
      "score2": score2,
      "isLive": isLive,
      "winningTeam": (winningTeam == null || winningTeam.trim().isEmpty)
          ? null
          : winningTeam.trim(),
    });
  }

  Future<void> updateMatch({
    required String id,
    required int score1,
    required int score2,
    required bool isLive,
    String? winningTeam,
  }) async {
    await _db.collection("matches").doc(id).update({
      "score1": score1,
      "score2": score2,
      "isLive": isLive,
      "winningTeam": (winningTeam == null || winningTeam.trim().isEmpty)
          ? null
          : winningTeam.trim(),
    });
  }

  Future<void> deleteMatch(String id) async {
    await _db.collection("matches").doc(id).delete();
  }
}
