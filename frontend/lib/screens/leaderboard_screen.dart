import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/player.dart';
import '../services/api_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<Player> topPlayers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchLeaderboard();
  }

  Future<void> _fetchLeaderboard() async {
    try {
      final response = await http.get(Uri.parse('${ApiService.baseUrl}/leaderboard'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body)['leaderboard'] as List;
        setState(() {
          topPlayers = data.map((e) => Player.fromJson(e)).toList();
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Global Leaderboard')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: topPlayers.length,
              itemBuilder: (context, index) {
                final p = topPlayers[index];
                return ListTile(
                  leading: CircleAvatar(child: Text('#${index + 1}')),
                  title: Text('Player: ${p.userId}'),
                  subtitle: Text('Wealth: \$${p.wealth.toStringAsFixed(0)} | Age: ${p.age}'),
                  trailing: const Icon(Icons.star, color: Colors.amber),
                );
              },
            ),
    );
  }
}
