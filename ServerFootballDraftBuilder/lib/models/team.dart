import 'player.dart';

class Team {
  final String draftId;
  final int? localId; // Helper for offline mode
  final int syncStatus; // 0=Synced, 1=Created, 2=Updated, 3=Deleted
  String teamName;
  String managerName;
  String playstyle;
  List<Player> startingEleven;
  List<Player> bench;
  double overallRating;
  DateTime createdAt;

  Team({
    this.draftId = '',
    this.localId,
    this.syncStatus = 0,
    required this.teamName,
    this.managerName = '',
    this.playstyle = 'Balanced',
    required this.startingEleven,
    required this.bench,
    required this.overallRating,
    required this.createdAt,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      draftId: json['id'].toString(),
      teamName: json['name'] as String,
      managerName: json['managerName'] as String? ?? '',
      playstyle: json['playstyle'] as String? ?? 'Balanced',
      overallRating: (json['overallRating'] as num).toDouble(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt'] as int),
      startingEleven: (json['startingEleven'] as List)
          .map((e) => Player.fromJson(e))
          .toList(),
      bench: (json['bench'] as List)
          .map((e) => Player.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (draftId.isNotEmpty) 'id': int.tryParse(draftId),
      'name': teamName,
      'managerName': managerName,
      'playstyle': playstyle,
      'overallRating': overallRating,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'startingEleven': startingEleven.map((e) => e.toJson()).toList(),
      'bench': bench.map((e) => e.toJson()).toList(),
    };
  }
}


