import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:w8_dart/model/player.dart';

// i ask chatGPT
class PlayerRepository {
  static const String _historyKey = "player_history";

  /// Loads all saved players from local storage (history)
  Future<List<Player>> loadPlayerHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_historyKey);
    if (jsonString == null) return [];

    final data = jsonDecode(jsonString);
    final List<dynamic> rawPlayers = data['players'] ?? [];

    return rawPlayers.map((p) {
      return Player(
        name: p['name'],
        id: p['id'],
        score: p['score'],
      );
    }).toList();
  }

  Future<void> savePlayerHistory(List<Player> players) async {
    final prefs = await SharedPreferences.getInstance();

    final data = {
      'players': players.map((p) => {
        'name': p.name,
        'id': p.id,
        'score': p.score,
      }).toList(),
    };

    await prefs.setString(_historyKey, jsonEncode(data));
  }

  Future<void> addPlayerToHistory(Player player) async {
    final players = await loadPlayerHistory();
    players.add(player);
    await savePlayerHistory(players);
  }
}
