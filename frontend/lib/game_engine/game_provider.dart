import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/player.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final playerProvider = StateNotifierProvider<PlayerNotifier, Player?>((ref) {
  return PlayerNotifier(ref.watch(apiServiceProvider));
});

class PlayerNotifier extends StateNotifier<Player?> {
  final ApiService _apiService;

  PlayerNotifier(this._apiService) : super(null);

  Future<void> createNewPlayer(String userId) async {
    try {
      final player = await _apiService.createPlayer(userId);
      state = player;
    } catch (e) {
      print("Error creating player from API: $e");
      // Fallback local player so app still opens if backend is unreachable.
      state = Player(
        id: 'offline_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        age: 18,
        wealth: 5000,
        skills: 20,
        happiness: 50,
        stress: 20,
        career: 'Junior AI Intern',
        country: 'Earth',
      );
    }
  }

  void updatePlayer(Player player) {
    state = player;
  }

  Future<void> refreshStats() async {
    if (state != null) {
      final updated = await _apiService.getPlayerStats(state!.id);
      state = updated;
    }
  }
}
