import 'package:shared_preferences/shared_preferences.dart';

import '../models/study_state.dart';

abstract class LearningStore {
  Future<LearningSnapshot?> load();

  Future<bool> save(LearningSnapshot snapshot);

  Future<bool> clear();
}

class LocalLearningStore implements LearningStore {
  static const storageKey = 'englishly.learning.snapshot.v1';

  @override
  Future<LearningSnapshot?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return LearningSnapshot.decode(raw);
    } on Object catch (_) {
      return null;
    }
  }

  @override
  Future<bool> save(LearningSnapshot snapshot) async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.setString(storageKey, snapshot.encode());
  }

  @override
  Future<bool> clear() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.remove(storageKey);
  }
}
