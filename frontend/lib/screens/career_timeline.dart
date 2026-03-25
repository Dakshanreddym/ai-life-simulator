import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game_engine/game_provider.dart';

class CareerTimelineScreen extends ConsumerWidget {
  const CareerTimelineScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(playerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Career & Timeline')),
      body: player == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    color: Colors.blueGrey[900],
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          const Icon(Icons.work, size: 48, color: Colors.blueAccent),
                          const SizedBox(height: 10),
                          const Text('Current Role', style: TextStyle(fontSize: 16, color: Colors.grey)),
                          Text(player.career, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Text('Skills Level: ${player.skills.toStringAsFixed(0)}', style: const TextStyle(color: Colors.greenAccent)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Timeline:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Expanded(
                    child: ListView(
                      children: [
                        _buildTimelineItem('Age 18', 'Started Life Simulator', true),
                        _buildTimelineItem('Age ${player.age}', 'Current Age. Reached ${player.career} status.', false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildTimelineItem(String age, String event, bool isPast) {
    return ListTile(
      leading: Column(
        children: [
          Icon(isPast ? Icons.check_circle : Icons.circle_outlined, color: isPast ? Colors.green : Colors.grey),
          const SizedBox(height: 4),  // replace expanded since ListTiles have bounded constraints
          Container(height: 10, width: 2, color: Colors.grey),
        ],
      ),
      title: Text(age, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(event),
    );
  }
}
