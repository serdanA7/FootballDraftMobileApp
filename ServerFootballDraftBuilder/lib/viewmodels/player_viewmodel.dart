import 'package:flutter/foundation.dart';
import '../data/api_service.dart';
import '../data/db/app_database.dart';
import '../models/player.dart';

class PlayerViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final AppDatabase _db;
  
  PlayerViewModel(this._db);

  List<Player> _players = [];
  List<Player> get players => _players;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadPlayers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Load from Local DB first (Fast)
      final localPlayers = await _db.playerDao.getAllPlayers();
      if (localPlayers.isNotEmpty) {
        _players = localPlayers;
        notifyListeners(); // Show cached data immediately
      }

      // 2. Fetch from API (Network)
      try {
        final remotePlayers = await _apiService.fetchPlayers();
        _players = remotePlayers;
        notifyListeners();
        
        // 3. Update Local DB
        await _db.playerDao.insertAllPlayers(remotePlayers);
      } catch (e) {
        print('API fetch failed, using local cache: $e');
        if (_players.isEmpty) {
           _errorMessage = 'Failed to load players. Please check connection.';
        }
      }
    } catch (e) {
      _errorMessage = 'Database error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
