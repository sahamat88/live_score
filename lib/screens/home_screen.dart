// lib/screens/home_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/cricket_match.dart';
import '../services/match_service.dart';
import '../widgets/match_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = MatchService();

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1C),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Cricket Live",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: service.getMatchesStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "No matches found",
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          final matches = docs.map((doc) {
            return CricketMatch.fromJson(
              doc.id,
              doc.data() as Map<String, dynamic>,
            );
          }).toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];

              return MatchCard(
                match: match,
                onEdit: () => _updateDialog(context, service, match),
                onDelete: () => _deleteDialog(context, service, match.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () => _addDialog(context, service),
      ),
    );
  }

  static void _addDialog(BuildContext context, MatchService service) {
    final team1 = TextEditingController();
    final team2 = TextEditingController();
    final score1 = TextEditingController(text: "0");
    final score2 = TextEditingController(text: "0");
    final winning = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Add Match"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: team1,
                decoration: const InputDecoration(labelText: "Team 1"),
              ),
              TextField(
                controller: team2,
                decoration: const InputDecoration(labelText: "Team 2"),
              ),
              TextField(
                controller: score1,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Score 1"),
              ),
              TextField(
                controller: score2,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Score 2"),
              ),
              TextField(
                controller: winning,
                decoration: const InputDecoration(
                  labelText: "Winning Team (optional)",
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (team1.text.trim().isEmpty || team2.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Enter team names")),
                );
                return;
              }

              await service.addMatch(
                team1: team1.text.trim(),
                team2: team2.text.trim(),
                score1: int.tryParse(score1.text) ?? 0,
                score2: int.tryParse(score2.text) ?? 0,
                isLive: true,
                winningTeam: winning.text.trim(),
              );

              Navigator.pop(ctx);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  static void _updateDialog(
    BuildContext context,
    MatchService service,
    CricketMatch match,
  ) {
    final score1 = TextEditingController(text: match.score1.toString());
    final score2 = TextEditingController(text: match.score2.toString());
    final winning = TextEditingController(text: match.winningTeam ?? "");
    bool live = match.isLive;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text("Update Match"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                Text("${match.team1} vs ${match.team2}"),
                TextField(
                  controller: score1,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Score 1"),
                ),
                TextField(
                  controller: score2,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Score 2"),
                ),
                TextField(
                  controller: winning,
                  decoration: const InputDecoration(
                    labelText: "Winning Team (optional)",
                  ),
                ),
                Row(
                  children: [
                    Checkbox(
                      value: live,
                      onChanged: (v) => setState(() => live = v ?? false),
                    ),
                    const Text("Live"),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await service.updateMatch(
                  id: match.id,
                  score1: int.tryParse(score1.text) ?? 0,
                  score2: int.tryParse(score2.text) ?? 0,
                  isLive: live,
                  winningTeam: winning.text.trim(),
                );

                Navigator.pop(ctx);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }

  static void _deleteDialog(
    BuildContext context,
    MatchService service,
    String id,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Match?"),
        content: const Text("This will delete the match."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await service.deleteMatch(id);
              Navigator.pop(ctx);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
