import 'dart:convert';

import 'learning_models.dart';

class VocabularyProgress {
  const VocabularyProgress({
    this.mastery = WordMastery.newWord,
    this.favorite = false,
    this.reviewCount = 0,
    this.lastReviewed,
    this.nextReview,
  });

  final WordMastery mastery;
  final bool favorite;
  final int reviewCount;
  final DateTime? lastReviewed;
  final DateTime? nextReview;

  bool isDue(DateTime now) {
    if (nextReview == null) return true;
    return _dateOnly(nextReview!).compareTo(_dateOnly(now)) <= 0;
  }

  VocabularyProgress copyWith({
    WordMastery? mastery,
    bool? favorite,
    int? reviewCount,
    DateTime? lastReviewed,
    DateTime? nextReview,
  }) {
    return VocabularyProgress(
      mastery: mastery ?? this.mastery,
      favorite: favorite ?? this.favorite,
      reviewCount: reviewCount ?? this.reviewCount,
      lastReviewed: lastReviewed ?? this.lastReviewed,
      nextReview: nextReview ?? this.nextReview,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mastery': mastery.name,
      'favorite': favorite,
      'reviewCount': reviewCount,
      'lastReviewed': lastReviewed?.toIso8601String(),
      'nextReview': nextReview?.toIso8601String(),
    };
  }

  factory VocabularyProgress.fromJson(Map<String, dynamic> json) {
    final masteryName = json['mastery'] as String?;
    final mastery = WordMastery.values.firstWhere(
      (value) => value.name == masteryName,
      orElse: () => WordMastery.newWord,
    );
    return VocabularyProgress(
      mastery: mastery,
      favorite: json['favorite'] == true,
      reviewCount: _asInt(json['reviewCount']),
      lastReviewed: _asDate(json['lastReviewed']),
      nextReview: _asDate(json['nextReview']),
    );
  }
}

class StudyEvent {
  const StudyEvent({
    required this.date,
    required this.kind,
    required this.count,
    required this.minutes,
    this.score,
  });

  final DateTime date;
  final String kind;
  final int count;
  final int minutes;
  final double? score;

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'kind': kind,
      'count': count,
      'minutes': minutes,
      'score': score,
    };
  }

  factory StudyEvent.fromJson(Map<String, dynamic> json) {
    return StudyEvent(
      date: _asDate(json['date']) ?? DateTime.now(),
      kind: json['kind'] as String? ?? 'study',
      count: _asInt(json['count']),
      minutes: _asInt(json['minutes']),
      score: (json['score'] as num?)?.toDouble(),
    );
  }
}

class MockExamResult {
  const MockExamResult({
    required this.id,
    required this.date,
    required this.level,
    required this.totalScore,
    required this.maxScore,
    required this.durationSeconds,
    required this.sectionScores,
  });

  final String id;
  final DateTime date;
  final ExamLevel level;
  final int totalScore;
  final int maxScore;
  final int durationSeconds;
  final Map<String, int> sectionScores;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'level': level.name,
      'totalScore': totalScore,
      'maxScore': maxScore,
      'durationSeconds': durationSeconds,
      'sectionScores': sectionScores,
    };
  }

  factory MockExamResult.fromJson(Map<String, dynamic> json) {
    final levelName = json['level'] as String?;
    final level = ExamLevel.values.firstWhere(
      (value) => value.name == levelName,
      orElse: () => ExamLevel.cet4,
    );
    final rawSections = json['sectionScores'];
    final sections = <String, int>{};
    if (rawSections is Map) {
      for (final entry in rawSections.entries) {
        if (entry.key is String && entry.value is num) {
          sections[entry.key as String] = (entry.value as num).toInt();
        }
      }
    }
    return MockExamResult(
      id: json['id'] as String? ?? 'imported-result',
      date: _asDate(json['date']) ?? DateTime.now(),
      level: level,
      totalScore: _asInt(json['totalScore']),
      maxScore: _asInt(json['maxScore']),
      durationSeconds: _asInt(json['durationSeconds']),
      sectionScores: sections,
    );
  }
}

class LearningSnapshot {
  const LearningSnapshot({
    this.version = 1,
    this.level = ExamLevel.cet4,
    this.remindersEnabled = true,
    this.soundEnabled = true,
    this.dailyTarget = 30,
    this.targetDate,
    this.vocabulary = const {},
    this.mistakeReviewed = const {},
    this.events = const [],
    this.mockResults = const [],
  });

  final int version;
  final ExamLevel level;
  final bool remindersEnabled;
  final bool soundEnabled;
  final int dailyTarget;
  final DateTime? targetDate;
  final Map<String, VocabularyProgress> vocabulary;
  final Map<String, bool> mistakeReviewed;
  final List<StudyEvent> events;
  final List<MockExamResult> mockResults;

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'level': level.name,
      'settings': {
        'reminders': remindersEnabled,
        'sound': soundEnabled,
        'dailyTarget': dailyTarget,
        'targetDate': targetDate?.toIso8601String(),
      },
      'words': vocabulary.map((key, value) => MapEntry(key, value.toJson())),
      'mistakeReviewed': mistakeReviewed,
      'events': events.map((event) => event.toJson()).toList(),
      'mockResults': mockResults.map((result) => result.toJson()).toList(),
    };
  }

  String encode() => jsonEncode(toJson());

  factory LearningSnapshot.fromJson(Map<String, dynamic> json) {
    final version = _asInt(json['version']);
    if (version != 1) throw const FormatException('Unsupported backup version');
    final levelName = json['level'] as String?;
    final level = ExamLevel.values.firstWhere(
      (value) => value.name == levelName,
      orElse: () => ExamLevel.cet4,
    );
    final settings = json['settings'] is Map
        ? Map<String, dynamic>.from(json['settings'] as Map)
        : <String, dynamic>{};
    final vocabulary = <String, VocabularyProgress>{};
    if (json['words'] is Map) {
      for (final entry in (json['words'] as Map).entries) {
        if (entry.key is String && entry.value is Map) {
          vocabulary[entry.key as String] = VocabularyProgress.fromJson(
            Map<String, dynamic>.from(entry.value as Map),
          );
        }
      }
    }
    final mistakeReviewed = <String, bool>{};
    if (json['mistakeReviewed'] is Map) {
      for (final entry in (json['mistakeReviewed'] as Map).entries) {
        if (entry.key is String && entry.value is bool) {
          mistakeReviewed[entry.key as String] = entry.value as bool;
        }
      }
    }
    final events = _decodeList(json['events'], StudyEvent.fromJson);
    final mockResults = _decodeList(
      json['mockResults'],
      MockExamResult.fromJson,
    );
    return LearningSnapshot(
      version: version,
      level: level,
      remindersEnabled: settings['reminders'] != false,
      soundEnabled: settings['sound'] != false,
      dailyTarget: _asInt(settings['dailyTarget']) == 0
          ? 30
          : _asInt(settings['dailyTarget']),
      targetDate: _asDate(settings['targetDate']),
      vocabulary: vocabulary,
      mistakeReviewed: mistakeReviewed,
      events: events,
      mockResults: mockResults,
    );
  }

  factory LearningSnapshot.decode(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map) {
      throw const FormatException('Backup must be a JSON object');
    }
    return LearningSnapshot.fromJson(Map<String, dynamic>.from(decoded));
  }
}

List<T> _decodeList<T>(dynamic raw, T Function(Map<String, dynamic>) decoder) {
  if (raw is! List) return <T>[];
  return raw
      .whereType<Map>()
      .map((item) => decoder(Map<String, dynamic>.from(item)))
      .toList();
}

int _asInt(dynamic value) => value is num && value.isFinite ? value.toInt() : 0;

DateTime? _asDate(dynamic value) {
  if (value is! String) return null;
  return DateTime.tryParse(value);
}

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);
