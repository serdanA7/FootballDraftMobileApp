import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:football_draft_builder_flutter/data/db/app_database.dart';
import 'package:football_draft_builder_flutter/data/repository/draft_repository.dart';
import 'package:football_draft_builder_flutter/models/team.dart';

void main() {
  test('Persistence Test - Save and Load Draft', () async {
    // 1. Setup temporary file for DB
    final tempDir = Directory.systemTemp.createTempSync('db_test');
    final file = File('${tempDir.path}/test_drafts.db');
    
    // Ensure clean state
    if (file.existsSync()) {
      file.deleteSync();
    }

    print('Test DB Path: ${file.path}');

    // 2. Open DB (Session 1)
    var db = AppDatabase(NativeDatabase(file));
    var repo = DraftRepository(db);

    // 3. Create a Dummy Draft
    final team = Team(
      draftId: 'test_1',
      teamName: 'Test Team',
      managerName: 'Test Manager',
      playstyle: 'Balanced',
      overallRating: 85.5,
      createdAt: DateTime.now(),
      startingEleven: [],
      bench: [],
    );

    // 4. Save
    await repo.saveDraft(team);
    print('Draft saved.');

    // 5. Close DB
    await db.close();
    print('DB closed.');

    // 6. Reopen DB (Session 2) - SAME FILE
    db = AppDatabase(NativeDatabase(file));
    repo = DraftRepository(db);

    // 7. Fetch
    final drafts = await repo.watchAllDrafts().first;
    print('Fetched ${drafts.length} drafts.');

    // 8. Verify
    expect(drafts.length, 1);
    expect(drafts.first.teamName, 'Test Team');

    // Cleanup
    await db.close();
    try {
      tempDir.deleteSync(recursive: true);
    } catch (e) {
      print('Cleanup error (ignored): $e');
    }
  });
}
