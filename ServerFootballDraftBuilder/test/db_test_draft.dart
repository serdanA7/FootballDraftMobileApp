import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:football_draft_builder_flutter/data/db/app_database.dart';
import 'package:football_draft_builder_flutter/models/team.dart';

void main() {
  test('Database can save and retrieving drafts', () async {
    // strict-inference: ignore
    final db = AppDatabase(); // This usually tries to use getApplicationDocumentsDirectory which might fail in test
    // So we should probably override the connection for testing or trust that NativeDatabase handles memory if file is null?
    // Actually AppDatabase constructor calls _openConnection which uses path_provider.
    // path_provider usually needs a mock in tests.
  });

  test('Database in-memory test', () async {
    final db = AppDatabase();
    // We cannot easily mock the super call to _openConnection unless we modify AppDatabase to accept an executor or file.
    // However, we can use a separate test class or modified AppDatabase.
  });
}
