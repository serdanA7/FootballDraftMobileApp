import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'draft_dao.dart';
import 'player_dao.dart';
import '../../models/player.dart';

part 'app_database.g.dart';

class Drafts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get manager => text()();
  TextColumn get playstyle => text()();
  RealColumn get rating => real()();
  DateTimeColumn get date => dateTime()();
  TextColumn get starters => text()(); // JSON string
  TextColumn get bench => text()();    // JSON string
  
  // Offline Sync Columns
  IntColumn get serverId => integer().nullable()();
  // 0=SYNCED, 1=CREATED_LOCALLY, 2=UPDATED_LOCALLY, 3=DELETED_LOCALLY
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
}

@DataClassName('LocalPlayer')
class Players extends Table {
  IntColumn get id => integer()(); // Not auto-increment, using server ID
  TextColumn get name => text()();
  TextColumn get position => text()();
  IntColumn get rating => integer()();
  TextColumn get club => text()();
  TextColumn get nation => text()();
  TextColumn get imageUrl => text()();
  
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Drafts, Players], daos: [DraftDao, PlayerDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(drafts, drafts.serverId);
          await m.addColumn(drafts, drafts.syncStatus);
        }
        if (from < 3) {
          await m.createTable(players);
        }
      },
    );
  }

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'drafts.db'));
      print('---------- DATABASE PATH: ${file.path} ----------');
      return NativeDatabase.createInBackground(file);
    });
  }
}
