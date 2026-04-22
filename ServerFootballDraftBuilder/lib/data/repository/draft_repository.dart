import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';

import 'package:synchronized/synchronized.dart';
import '../api_service.dart';
import '../websocket_service.dart';
import '../../models/team.dart';
import '../../models/player.dart';
import '../db/app_database.dart';
import '../db/draft_dao.dart';

class DraftRepository {
  final ApiService _apiService;
  final WebSocketService _wsService;
  late final AppDatabase _db;
  late final DraftDao _dao;
  final _lock = Lock();

  // We expose the stream from the DB directly
  Stream<List<Team>> watchAllDrafts() => _dao.watchAllDrafts();

  DraftRepository({ApiService? apiService, WebSocketService? wsService, AppDatabase? db})
      : _apiService = apiService ?? ApiService(),
        _wsService = wsService ?? WebSocketService() {
    
    _db = db ?? AppDatabase();
    _dao = _db.draftDao;

    // Activate WebSocket
    _wsService.activate();

    // Listen to WS updates and trigger sync
    _wsService.updateStream.listen((_) {
      print('WS Update received -> Syncing from server');
      syncFromServer();
    });

    // Initial sync
    sync();
  }

  /// Main Sync Logic: Push local changes, then pull server changes
  Future<void> sync() async {
    print('Starting Sync...');
    await syncToServer();
    await syncFromServer();
  }

  bool _isSyncing = false;

  /// Push pending local changes to Server
  Future<void> syncToServer() async {
    await _lock.synchronized(() async {
      if (_isSyncing) return;
      _isSyncing = true;

      try {
        final unsynced = await _dao.getUnsyncedDrafts();
        if (unsynced == null || unsynced.isEmpty) return;

        for (final draft in unsynced) {
          // Double check status inside loop in case it changed
          if (draft.syncStatus == 0) continue;

          try {
            if (draft.syncStatus == 1) {
              // CREATED LOCALLY -> POST
              final team = _mapRowToTeam(draft);
              final savedTeam = await _apiService.saveDraft(team);
              await _dao.markAsSynced(draft.id, int.tryParse(savedTeam.draftId));
              print('Synced Create: ${draft.id} -> ${savedTeam.draftId}');
            } else if (draft.syncStatus == 2) {
              // UPDATED LOCALLY -> POST (Acting as Update)
              final team = _mapRowToTeam(draft);
              // ApiService saveDraft uses POST. Assuming backend handles update if ID is present.
              // Note: Backend might need serverId in the body JSON.
              // Ensure serverId is passed in the team object
              await _apiService.saveDraft(team); 
              await _dao.markAsSynced(draft.id, draft.serverId);
              print('Synced Update: ${draft.id}');
            } else if (draft.syncStatus == 3) {
              // DELETED LOCALLY -> DELETE
              if (draft.serverId != null) {
                await _apiService.deleteDraft(draft.serverId!);
                // Hard delete locally
                await _dao.deleteDraftSmart(draft.id); 
                print('Synced Delete: ${draft.id}');
              } else {
                 // Was never on server, just delete
                 await _dao.deleteDraftSmart(draft.id);
              }
            }
          } catch (e) {
            print('Sync failed for draft ${draft.id}: $e');
            // Keep as unsynced
          }
        }
      } finally {
        _isSyncing = false;
      }
    });
  }

  /// Pull latest data from Server
  Future<void> syncFromServer() async {
    await _lock.synchronized(() async {
      try {
        final serverDrafts = await _apiService.fetchDrafts();
        
        for (final team in serverDrafts) {
          // Convert Team to Companion
          final serverId = int.tryParse(team.draftId);
          if (serverId == null) continue;

          final companion = DraftsCompanion(
            serverId: Value(serverId),
            syncStatus: const Value(0), // Synced
            name: Value(team.teamName),
            manager: Value(team.managerName),
            playstyle: Value(team.playstyle),
            rating: Value(team.overallRating),
            date: Value(team.createdAt),
            starters: Value(jsonEncode(team.startingEleven.map((e) => e.toJson()).toList())),
            bench: Value(jsonEncode(team.bench.map((e) => e.toJson()).toList())),
          );

          await _dao.upsertFromServer(companion);
        }
        print('Synced ${serverDrafts.length} drafts from server');
      } catch (e) {
        print('Error fetching from server: $e');
      }
    });
  }

  Future<void> refreshDrafts() async {
    // Just trigger sync
    await sync();
  }

  Future<void> saveDraft(Team team) async {
    final isCreate = team.localId == null && team.draftId.isEmpty;

    // 1. Save to Local DB
    if (!isCreate && team.localId != null) {
       // Update: Set status = 2 (UPDATED_LOCALLY)
       final companion = _mapTeamToCompanion(team).copyWith(
         id: Value(team.localId!),
         syncStatus: const Value(2),
       );
       await _dao.updateLocalDraft(companion);
    } else {
       // Create: Set status = 1 (CREATED_LOCALLY)
       final companion = _mapTeamToCompanion(team).copyWith(
         syncStatus: const Value(1),
       );
       await _dao.createLocalDraft(companion);
    }

    // 2. Try to Sync immediately
    syncToServer();
  }

  Future<void> updateDraft(Team team) async {
    await saveDraft(team);
  }

  Future<void> deleteDraft(int localId) async {
     await _dao.deleteDraftSmart(localId);
     sync();
  }
  
  // Helpers
  Team _mapRowToTeam(Draft row) {
     final starterList = (jsonDecode(row.starters) as List)
            .map((e) => Player.fromJson(e))
            .toList();
     final benchList = (jsonDecode(row.bench) as List)
            .map((e) => Player.fromJson(e))
            .toList();

     return Team(
       draftId: row.serverId?.toString() ?? '',
       localId: row.id,
       syncStatus: row.syncStatus,
       teamName: row.name,
       managerName: row.manager,
       playstyle: row.playstyle,
       overallRating: row.rating,
       createdAt: row.date,
       startingEleven: starterList,
       bench: benchList,
     );
  }
  
  DraftsCompanion _mapTeamToCompanion(Team team) {
    return DraftsCompanion(
      name: Value(team.teamName),
      manager: Value(team.managerName),
      playstyle: Value(team.playstyle),
      rating: Value(team.overallRating),
      date: Value(team.createdAt),
      starters: Value(jsonEncode(team.startingEleven.map((e) => e.toJson()).toList())),
      bench: Value(jsonEncode(team.bench.map((e) => e.toJson()).toList())),
      serverId: team.draftId.isNotEmpty ? Value(int.tryParse(team.draftId)) : const Value.absent(),
    );
  }
}
