import 'package:drift/drift.dart';
import 'app_database.dart';
import '../../models/player.dart';

part 'player_dao.g.dart';

@DriftAccessor(tables: [Players])
class PlayerDao extends DatabaseAccessor<AppDatabase> with _$PlayerDaoMixin {
  PlayerDao(AppDatabase db) : super(db);

  Future<List<Player>> getAllPlayers() {
    return select(players).get().then((rows) {
      return rows.map((row) {
        return Player(
          id: row.id,
          name: row.name,
          position: row.position,
          rating: row.rating,
          club: row.club,
          nation: row.nation,
          imageUrl: row.imageUrl,
        );
      }).toList();
    });
  }

  Future<void> insertAllPlayers(List<Player> newPlayers) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        players,
        newPlayers.map((p) => PlayersCompanion.insert(
              id: Value(p.id),
              name: p.name,
              position: p.position,
              rating: p.rating,
              club: p.club,
              nation: p.nation,
              imageUrl: p.imageUrl,
            )),
      );
    });
  }
  
  Future<void> deleteAllPlayers() {
    return delete(players).go();
  }
}
