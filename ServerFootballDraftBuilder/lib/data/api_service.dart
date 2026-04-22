import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/team.dart';
import '../models/player.dart';

class ApiService {
  // Use 10.0.2.2 for Android emulator, localhost for iOS/Web.
  // Since user is on Windows (likely testing on Windows desktop or emulator),
  // we might need configuration. For now, assuming localhost for Windows Desktop app.
  // OPTION 1: Android Emulator (Standard way)
  static const String baseUrl = 'http://10.0.2.2:8080';

  // OPTION 2: Physical Device OR Emulator with `adb reverse`
  // Run this in terminal: adb reverse tcp:8080 tcp:8080
  // static const String baseUrl = 'http://localhost:8080';

  Future<List<Player>> fetchPlayers() async {
    final response = await http.get(Uri.parse('$baseUrl/players')).timeout(const Duration(seconds: 3));

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Player.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load players');
    }
  }

  Future<List<Team>> fetchDrafts() async {
    final response = await http.get(Uri.parse('$baseUrl/drafts')).timeout(const Duration(seconds: 3));

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Team.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load drafts');
    }
  }

  Future<Team> saveDraft(Team team) async {
    final response = await http.post(
      Uri.parse('$baseUrl/drafts'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(team.toJson()),
    ).timeout(const Duration(seconds: 3));

    if (response.statusCode == 200) {
      return Team.fromJson(jsonDecode(response.body));
    } else {
      print('Backend error: ${response.body}');
      throw Exception('Failed to save draft: ${response.body}');
    }
  }

  Future<void> deleteDraft(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/drafts/$id'),
    ).timeout(const Duration(seconds: 3));

    if (response.statusCode != 200) {
      throw Exception('Failed to delete draft');
    }
  }
}
