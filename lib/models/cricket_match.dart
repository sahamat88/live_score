// lib/models/cricket_match.dart
class CricketMatch {
  final String id;
  final String team1;
  final String team2;
  final int score1;
  final int score2;
  final bool isLive;
  final String? winningTeam;

  CricketMatch({
    required this.id,
    required this.team1,
    required this.team2,
    required this.score1,
    required this.score2,
    required this.isLive,
    this.winningTeam,
  });

  factory CricketMatch.fromJson(String id, Map<String, dynamic> json) {
    return CricketMatch(
      id: id,
      team1: json['team1'] ?? '',
      team2: json['team2'] ?? '',
      score1: (json['score1'] ?? 0) as int,
      score2: (json['score2'] ?? 0) as int,
      isLive: (json['isLive'] ?? false) as bool,
      winningTeam: json['winningTeam'],
    );
  }
}
