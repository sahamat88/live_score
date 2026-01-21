import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddMatchScreen extends StatefulWidget {
  const AddMatchScreen({super.key});

  @override
  State<AddMatchScreen> createState() => _AddMatchScreenState();
}

class _AddMatchScreenState extends State<AddMatchScreen> {
  final team1 = TextEditingController();
  final team2 = TextEditingController();
  final firestore = FirebaseFirestore.instance;
  bool isLive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Match")),
      body: Padding(
        padding: const EdgeInsets.all(16),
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
            SwitchListTile(
              title: const Text("Live Match"),
              value: isLive,
              onChanged: (v) => setState(() => isLive = v),
            ),
            ElevatedButton(
              child: const Text("SAVE"),
              onPressed: () {
                firestore.collection("matches").add({
                  'team1': team1.text,
                  'team2': team2.text,
                  'score1': 0,
                  'score2': 0,
                  'isLive': isLive,
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
