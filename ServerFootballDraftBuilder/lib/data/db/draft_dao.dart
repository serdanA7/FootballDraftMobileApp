import 'dart:convert';
import 'package:drift/drift.dart';
import 'app_database.dart';
import '../../models/player.dart';
import '../../models/team.dart';

part 'draft_dao.g.dart';

@DriftAccessor(tables: [Drafts])
class DraftDao extends DatabaseAccessor<AppDatabase> with _$DraftDaoMixin {
  DraftDao(AppDatabase db) : super(db);

  Stream<List<Team>> watchAllDrafts() {
    return (select(drafts)
      ..where((t) => t.syncStatus.isNotValue(3))) // 3 = DELETED_LOCALLY
      .watch().map((rows) {
      return rows.map((row) {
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
      }).toList();
    });
  }

  Future<int> createLocalDraft(DraftsCompanion draft) {
    return into(drafts).insert(draft);
  }

  Future<void> updateLocalDraft(DraftsCompanion draft) {
    return update(drafts).replace(draft);
  }

  Future<List<Draft>?> getUnsyncedDrafts() {
    return (select(drafts)..where((t) => t.syncStatus.isNotValue(0))).get();
  }

  Future<void> markAsSynced(int localId, int? serverId) {
    return (update(drafts)..where((t) => t.id.equals(localId))).write(
      DraftsCompanion(
        syncStatus: const Value(0),
        serverId: serverId != null ? Value(serverId) : const Value.absent(),
      ),
    );
  }

  Future<void> upsertFromServer(DraftsCompanion draft) async {
    // Check if exists by serverId
    final serverId = draft.serverId.value;
    if (serverId == null) return;

    final exists = await (select(drafts)..where((t) => t.serverId.equals(serverId))).getSingleOrNull();
    
    if (exists != null) {
      // Update existing local record containing this serverId
      if (exists.syncStatus == 0) {
        await (update(drafts)..where((t) => t.id.equals(exists.id))).write(draft);
      }
    } else {
      // Heuristic Match: Check if we have a local draft that matches 
      // this incoming server draft (to handle race condition where WS arrives before POST response, or double POST)
      // We check for Name + Manager match. To avoid false positives, we could check creation time, but Name+Manager is usually enough.
      final candidates = await (select(drafts)
        ..where((t) => t.name.equals(draft.name.value)
          & t.manager.equals(draft.manager.value)
        )).get();
      
      print('DEBUG: Checking ${candidates.length} candidates against incoming: ${draft.name.value}');
      
      final heuristicMatch = await (select(drafts)
        ..where((t) => t.name.equals(draft.name.value)
          & t.manager.equals(draft.manager.value)
        )).getSingleOrNull();

      if (heuristicMatch != null) {
        print('MATCH FOUND: Local ${heuristicMatch.id} matches Server ${serverId}');
        // If it was already synced (status 0) but has different serverId, we link it to THIS serverId.
        // This effectively 'merges' duplicates.
        await (update(drafts)..where((t) => t.id.equals(heuristicMatch.id))).write(draft);
      } else {
        print('NO MATCH: Creating new record for Server ${serverId}. Candidates were:');
        for (var c in candidates) {
           print(' - Local: "${c.name}" / "${c.manager}" (Status: ${c.syncStatus}). Incoming: "${draft.name.value}" / "${draft.manager.value}"');
        }
        await into(drafts).insert(draft);
      }
    }
  }

  Future<void> deleteDraftSmart(int id) async {
    final draft = await (select(drafts)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (draft == null) return;
    
    if (draft.syncStatus == 1) { // 1 = CREATED_LOCALLY
       // Local only, hard delete
       await (delete(drafts)..where((t) => t.id.equals(id))).go();
    } else {
       // Mark as deleted for sync
       await (update(drafts)..where((t) => t.id.equals(id))).write(
         const DraftsCompanion(syncStatus: Value(3)), // 3 = DELETED_LOCALLY
       );
    }
  }
}
