import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game_engine/game_provider.dart';
import 'decision_screen.dart';
import 'leaderboard_screen.dart';
import 'financial_dashboard.dart';
import 'career_timeline.dart';

class HomeDashboard extends ConsumerStatefulWidget {
  const HomeDashboard({super.key});

  @override
  ConsumerState<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends ConsumerState<HomeDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (ref.read(playerProvider) == null) {
        ref.read(playerProvider.notifier).createNewPlayer(
            'test_user_${DateTime.now().millisecondsSinceEpoch}@example.com');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final player = ref.watch(playerProvider);
    final isOffline = player?.id.startsWith('offline_') ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Life Simulator'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              child: Text('Game Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.leaderboard),
              title: const Text('Leaderboard'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LeaderboardScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Financial Dashboard'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const FinancialDashboard()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Career & Timeline'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const CareerTimelineScreen()));
              },
            ),
          ],
        ),
      ),
      body: player == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isOffline)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Offline mode: backend unavailable. Using local fallback data.',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  _buildStatCard('Age', '${player.age} Years', Icons.person),
                  const SizedBox(height: 10),
                  _buildStatCard(
                      'Wealth',
                      '\$${player.wealth.toStringAsFixed(0)}',
                      Icons.attach_money),
                  const SizedBox(height: 10),
                  _buildStatCard(
                      'Happiness',
                      '${player.happiness.toStringAsFixed(0)} / 100',
                      Icons.emoji_emotions),
                  const SizedBox(height: 10),
                  _buildStatCard(
                      'Stress',
                      '${player.stress.toStringAsFixed(0)} / 100',
                      Icons.healing),
                  const SizedBox(height: 10),
                  _buildStatCard('Career', player.career, Icons.work),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                      backgroundColor: Colors.blueAccent,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DecisionScreen()),
                      );
                    },
                    child: const Text('Next Year (Make Decisions)',
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(value, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
