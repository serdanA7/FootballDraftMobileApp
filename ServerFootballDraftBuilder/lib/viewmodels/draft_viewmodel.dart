import 'package:flutter/foundation.dart';
import '../data/repository/draft_repository.dart';
import '../models/team.dart';

class DraftViewModel extends ChangeNotifier {
  final DraftRepository _repository;
  
  Stream<List<Team>>? _draftsStream;
  Stream<List<Team>> get draftsStream => _draftsStream ?? const Stream.empty();

  List<Team> _cachedDrafts = [];
  List<Team> get drafts => _cachedDrafts;

  DraftViewModel(this._repository) {
    _draftsStream = _repository.watchAllDrafts();
    // Listen strictly to cache the latest value (BehaviorSubject pattern)
    _draftsStream!.listen((data) {
      _cachedDrafts = data;
      notifyListeners(); // Optional if we mix Provider+Stream
    });
  }

  Future<void> refresh() async {
    await _repository.refreshDrafts();
  }

  Future<void> addDraft(Team team) async {
    await _repository.saveDraft(team);
  }

  Future<void> updateDraft(Team team) async {
    await _repository.updateDraft(team);
  }

  Future<void> deleteDraft(int localId) async {
    await _repository.deleteDraft(localId);
  }
}
