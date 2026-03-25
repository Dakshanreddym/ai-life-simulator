import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game_engine/game_provider.dart';
import 'simulation_result.dart';

class DecisionScreen extends ConsumerStatefulWidget {
  const DecisionScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<DecisionScreen> createState() => _DecisionScreenState();
}

class _DecisionScreenState extends ConsumerState<DecisionScreen> {
  List<dynamic>? options;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDecisions();
  }

  Future<void> _loadDecisions() async {
    final player = ref.read(playerProvider);
    if (player != null) {
      try {
        final api = ref.read(apiServiceProvider);
        final result = await api.getDecisions(player.id);
        setState(() {
          options = result;
          isLoading = false;
        });
      } catch (e) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _makeDecision(String decisionType) async {
    final player = ref.read(playerProvider);
    if (player != null) {
      setState(() => isLoading = true);
      try {
        final api = ref.read(apiServiceProvider);
        final result = await api.simulateDecision(player.id, decisionType);
        
        // ignore: use_build_context_synchronously
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SimulationResultScreen(
              logs: List<String>.from(result['logs']),
            ),
          ),
        );
        ref.read(playerProvider.notifier).refreshStats();
      } catch (e) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yearly Decisions'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : options == null || options!.isEmpty
              ? const Center(child: Text('No decisions available'))
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(bottom: 20),
                        child: Text(
                          'Choose your path for this year:',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: options!.length,
                          itemBuilder: (context, index) {
                            final opt = options![index];
                            return _buildDecisionCard(
                              opt['decision_type'],
                              opt['description'],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildDecisionCard(String type, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => _makeDecision(type),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                type,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
              const SizedBox(height: 10),
              Text(description),
            ],
          ),
        ),
      ),
    );
  }
}
