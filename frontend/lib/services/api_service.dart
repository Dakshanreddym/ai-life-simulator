import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/player.dart';

class ApiService {
  // For Android emulator use 10.0.2.2.
  // For physical Android device use your PC local network IP (e.g. 192.168.1.100).
  // For iOS simulator use 127.0.0.1.
  static const String defaultBaseUrl = 'http://10.0.2.2:8000/api';
  static const String baseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: defaultBaseUrl);

  Future<Player> createPlayer(String email) async {
    // 1. Create User
    final userResponse = await http
        .post(
          Uri.parse('$baseUrl/create_user'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'email': email, 'password': 'password'}),
        )
        .timeout(const Duration(seconds: 8));

    if (userResponse.statusCode != 200) {
      throw Exception('Failed to create user: ${userResponse.body}');
    }
    final userData = jsonDecode(userResponse.body);
    final userId = userData['_id'] ?? userData['id'];

    // 2. Create Player using the generated User ID
    final response = await http
        .post(
          Uri.parse('$baseUrl/create_player'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'user_id': userId}),
        )
        .timeout(const Duration(seconds: 8));

    if (response.statusCode == 200) {
      return Player.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to create player: ${response.body}');
  }

  Future<Player> getPlayerStats(String playerId) async {
    final response = await http
        .get(Uri.parse('$baseUrl/player_stats/$playerId'))
        .timeout(const Duration(seconds: 8));
    if (response.statusCode == 200) {
      return Player.fromJson(jsonDecode(response.body));
    }
    throw Exception('Failed to get stats: ${response.statusCode}');
  }

  Future<List<dynamic>> getDecisions(String playerId) async {
    final response = await http
        .get(Uri.parse('$baseUrl/get_decisions/$playerId'))
        .timeout(const Duration(seconds: 8));
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['options'];
    }
    throw Exception('Failed to load decisions: ${response.statusCode}');
  }

  Future<Map<String, dynamic>> simulateDecision(
      String playerId, String decisionType) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/simulate_decision'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(
              {'player_id': playerId, 'decision_type': decisionType}),
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to simulate decision: ${response.statusCode}');
  }
}
