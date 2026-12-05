import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/backup_codec.dart';
import '../data/learning_repository.dart';
import '../data/local_learning_store.dart';
import '../data/review_scheduler.dart';
import '../models/learning_models.dart';
import '../models/study_state.dart';

class LearningController extends ChangeNotifier {
  LearningController({
    LearningRepository? repository,
    LearningStore? store,
    DateTime Function()? now,
  }) : _repository = repository ?? LearningRepository(),
       _store = store ?? LocalLearningStore(),
       _now = now ?? DateTime.now {
    _loadLevelData();
    _tasks = _repository.dailyTasks();
    _restoreFuture = _restore();
  }

  final LearningRepository _repository;
  final LearningStore _store;
  final DateTime Function() _now;
  late final Future<void> _restoreFuture;
  ExamLevel _level = ExamLevel.cet4;
  int _selectedTab = 0;
  late List<VocabularyWord> _words;
  late List<PracticeQuestion> _questions;
  late List<MistakeItem> _mistakes;
  late List<DailyTask> _tasks;
  Map<String, VocabularyProgress> _vocabularyProgress = {};
  Map<String, bool> _mistakeReviewed = {};
  List<StudyEvent> _events = [];
  List<MockExamResult> _mockResults = [];
  int _wordIndex = 0;
  int _practiceIndex = 0;
  int? _selectedAnswer;
  bool _answerSubmitted = false;
  int _practiceCorrect = 0;
  bool _remindersEnabled = true;
  bool _soundEnabled = true;
  int _dailyTarget = 30;
  DateTime? _targetDate;
  String _searchQuery = '';
  WordMastery? _masteryFilter;
  bool _favoritesOnly = false;
  bool _isRestored = false;
  String? _storageMessage;

  bool _listeningTranscriptVisible = false;
  bool _listeningHintVisible = false;
  bool _listeningCompleted = false;
  bool _listeningUnderstood = false;
  String _translationDraft = '';
  bool _translationReferenceVisible = false;
  bool _translationCompleted = false;
  String _translationRating = '待自评';
  String _writingDraft = '';
  final Set<String> _writingChecks = {};
  bool _writingCompleted = false;

  Timer? _mockTimer;
  bool _mockActive = false;
  bool _mockSubmitted = false;
  int _mockIndex = 0;
  int _mockSecondsRemaining = 0;
  final Map<int, int> _mockAnswers = {};

  ExamLevel get level => _level;
  int get selectedTab => _selectedTab;
  List<VocabularyWord> get words => List.unmodifiable(_words);
  List<PracticeQuestion> get questions => List.unmodifiable(_questions);
  List<MistakeItem> get mistakes => _mistakes
      .map((mistake) {
        return mistake.copyWith(
          reviewed: _mistakeReviewed[mistake.id] ?? mistake.reviewed,
        );
      })
      .toList(growable: false);
  List<DailyTask> get tasks => List.unmodifiable(_tasks);
  bool get remindersEnabled => _remindersEnabled;
  bool get soundEnabled => _soundEnabled;
  int get dailyTarget => _dailyTarget;
  DateTime? get targetDate => _targetDate;
  int get wordIndex => _wordIndex;
  int get practiceIndex => _practiceIndex;
  int? get selectedAnswer => _selectedAnswer;
  bool get answerSubmitted => _answerSubmitted;
  int get practiceCorrect => _practiceCorrect;
  bool get isCurrentAnswerCorrect =>
      _selectedAnswer == _questions[_practiceIndex].correctIndex;
  VocabularyWord get currentWord => _words[_wordIndex];
  PracticeQuestion get currentQuestion => _questions[_practiceIndex];
  bool get isRestored => _isRestored;
  String? get storageMessage => _storageMessage;
  String get searchQuery => _searchQuery;
  WordMastery? get masteryFilter => _masteryFilter;
  bool get favoritesOnly => _favoritesOnly;
  bool get listeningTranscriptVisible => _listeningTranscriptVisible;
  bool get listeningHintVisible => _listeningHintVisible;
  bool get listeningCompleted => _listeningCompleted;
  bool get listeningUnderstood => _listeningUnderstood;
  String get translationDraft => _translationDraft;
  bool get translationReferenceVisible => _translationReferenceVisible;
  bool get translationCompleted => _translationCompleted;
  String get translationRating => _translationRating;
  String get writingDraft => _writingDraft;
  Set<String> get writingChecks => Set.unmodifiable(_writingChecks);
  bool get writingCompleted => _writingCompleted;
  bool get mockActive => _mockActive;
  bool get mockSubmitted => _mockSubmitted;
  int get mockIndex => _mockIndex;
  int get mockSecondsRemaining => _mockSecondsRemaining;
  List<MockExamResult> get mockResults => List.unmodifiable(_mockResults);
  int get mockAnswersCount => _mockAnswers.length;

  int get masteredWords => _words
      .where((word) => progressFor(word.id).mastery == WordMastery.mastered)
      .length;
  int get reviewQueue =>
      _words.where((word) => progressFor(word.id).isDue(_now())).length;
  int get favoriteCount =>
      _words.where((word) => progressFor(word.id).favorite).length;
  int get totalStudyMinutes =>
      _events.fold(0, (sum, event) => sum + event.minutes);
  int get completedStudyItems =>
      _events.fold(0, (sum, event) => sum + event.count);
  List<int> get lastSevenDayMinutes => List.generate(7, (index) {
    final day = _now().subtract(Duration(days: 6 - index));
    final key = _dateKey(day);
    return _events
        .where((event) => _dateKey(event.date) == key)
        .fold(0, (sum, event) => sum + event.minutes);
  });
  List<double> get lastSevenDayAccuracy => List.generate(7, (index) {
    final day = _now().subtract(Duration(days: 6 - index));
    final key = _dateKey(day);
    final scored = _events
        .where((event) => _dateKey(event.date) == key && event.score != null)
        .toList();
    if (scored.isEmpty) return 0;
    return scored.fold<double>(0, (sum, event) => sum + event.score!) /
        scored.length;
  });
  double get accuracy {
    final scored = _events.where((event) => event.score != null).toList();
    if (scored.isEmpty) return 0;
    return scored.fold<double>(0, (sum, event) => sum + event.score!) /
        scored.length;
  }

  double get todayProgress {
    final today = _dateKey(_now());
    final todayItems = _events
        .where((event) => _dateKey(event.date) == today)
        .fold(0, (sum, event) => sum + event.count);
    final target = _dailyTarget.clamp(1, 180);
    return (todayItems / target).clamp(0, 1).toDouble();
  }

  List<VocabularyWord> get filteredWords {
    final query = _searchQuery.trim().toLowerCase();
    return _words
        .where((word) {
          final progress = progressFor(word.id);
          final matchesQuery =
              query.isEmpty ||
              word.word.toLowerCase().contains(query) ||
              word.meaning.toLowerCase().contains(query) ||
              word.example.toLowerCase().contains(query);
          final matchesMastery =
              _masteryFilter == null || progress.mastery == _masteryFilter;
          final matchesFavorite = !_favoritesOnly || progress.favorite;
          return matchesQuery && matchesMastery && matchesFavorite;
        })
        .toList(growable: false);
  }

  Future<void> get ready => _restoreFuture;

  LearningSnapshot get snapshot => LearningSnapshot(
    level: _level,
    remindersEnabled: _remindersEnabled,
    soundEnabled: _soundEnabled,
    dailyTarget: _dailyTarget,
    targetDate: _targetDate,
    vocabulary: Map.unmodifiable(_vocabularyProgress),
    mistakeReviewed: Map.unmodifiable(_mistakeReviewed),
    events: List.unmodifiable(_events),
    mockResults: List.unmodifiable(_mockResults),
  );

  VocabularyProgress progressFor(String wordId) =>
      _vocabularyProgress[wordId] ?? const VocabularyProgress();

  bool isWordFavorite(String wordId) => progressFor(wordId).favorite;

  void selectTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  void setLevel(ExamLevel level) {
    if (_level == level) return;
    _level = level;
    _loadLevelData();
    _persist();
    notifyListeners();
  }

  void rateCurrentWord(WordMastery mastery) {
    rateWord(currentWord.id, mastery);
    _wordIndex = _words.isEmpty ? 0 : (_wordIndex + 1) % _words.length;
    notifyListeners();
  }

  void rateWord(String wordId, WordMastery mastery) {
    final nextProgress = ReviewScheduler.rate(
      previous: progressFor(wordId),
      mastery: mastery,
      now: _now(),
    );
    _vocabularyProgress = {..._vocabularyProgress, wordId: nextProgress};
    _updateTask('words', 1);
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: 'word',
        count: 1,
        minutes: 2,
        score: mastery == WordMastery.mastered ? 1 : 0.5,
      ),
    );
    _persist();
    notifyListeners();
  }

  void toggleFavorite(String wordId) {
    final previous = progressFor(wordId);
    _vocabularyProgress = {
      ..._vocabularyProgress,
      wordId: previous.copyWith(favorite: !previous.favorite),
    };
    _persist();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setMasteryFilter(WordMastery? filter) {
    _masteryFilter = filter;
    notifyListeners();
  }

  void setFavoritesOnly(bool value) {
    _favoritesOnly = value;
    notifyListeners();
  }

  void clearWordFilters() {
    _searchQuery = '';
    _masteryFilter = null;
    _favoritesOnly = false;
    notifyListeners();
  }

  void nextWord() {
    _wordIndex = (_wordIndex + 1) % _words.length;
    notifyListeners();
  }

  void selectAnswer(int index) {
    if (_answerSubmitted) return;
    _selectedAnswer = index;
    notifyListeners();
  }

  void submitAnswer() {
    if (_selectedAnswer == null || _answerSubmitted) return;
    _answerSubmitted = true;
    if (isCurrentAnswerCorrect) {
      _practiceCorrect++;
      _updateTask('practice', 1);
    } else {
      _mistakes = [
        ..._mistakes,
        MistakeItem(
          id: 'session-${currentQuestion.id}',
          type: currentQuestion.type,
          prompt: currentQuestion.prompt,
          reason: currentQuestion.explanation,
        ),
      ];
    }
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: currentQuestion.type.name,
        count: 1,
        minutes: 2,
        score: isCurrentAnswerCorrect ? 1 : 0,
      ),
    );
    _persist();
    notifyListeners();
  }

  void nextQuestion() {
    _practiceIndex = (_practiceIndex + 1) % _questions.length;
    _selectedAnswer = null;
    _answerSubmitted = false;
    notifyListeners();
  }

  void markMistakeReviewed(String id) {
    _mistakeReviewed = {..._mistakeReviewed, id: true};
    _persist();
    notifyListeners();
  }

  void setReminders(bool value) {
    _remindersEnabled = value;
    _persist();
    notifyListeners();
  }

  void setSound(bool value) {
    _soundEnabled = value;
    _persist();
    notifyListeners();
  }

  void setDailyTarget(int target) {
    _dailyTarget = target;
    _persist();
    notifyListeners();
  }

  void setTargetDate(DateTime date) {
    _targetDate = date;
    _persist();
    notifyListeners();
  }

  void toggleListeningTranscript() {
    _listeningTranscriptVisible = !_listeningTranscriptVisible;
    notifyListeners();
  }

  void toggleListeningHint() {
    _listeningHintVisible = !_listeningHintVisible;
    notifyListeners();
  }

  void setListeningUnderstood(bool value) {
    _listeningUnderstood = value;
    notifyListeners();
  }

  void completeListening() {
    if (_listeningCompleted) return;
    _listeningCompleted = true;
    _updateTask('listening', 1);
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: 'listening',
        count: 1,
        minutes: 5,
        score: _listeningUnderstood ? 1 : 0.5,
      ),
    );
    _persist();
    notifyListeners();
  }

  void setTranslationDraft(String value) {
    _translationDraft = value;
    notifyListeners();
  }

  void toggleTranslationReference() {
    _translationReferenceVisible = !_translationReferenceVisible;
    notifyListeners();
  }

  void setTranslationRating(String rating) {
    _translationRating = rating;
    notifyListeners();
  }

  void completeTranslation() {
    if (_translationCompleted) return;
    _translationCompleted = true;
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: 'translation',
        count: 1,
        minutes: 6,
        score: _translationRating == '掌握' ? 1 : 0.6,
      ),
    );
    _persist();
    notifyListeners();
  }

  void setWritingDraft(String value) {
    _writingDraft = value;
    notifyListeners();
  }

  void toggleWritingCheck(String check) {
    if (_writingChecks.contains(check)) {
      _writingChecks.remove(check);
    } else {
      _writingChecks.add(check);
    }
    notifyListeners();
  }

  void completeWriting() {
    if (_writingCompleted) return;
    _writingCompleted = true;
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: 'writing',
        count: 1,
        minutes: 15,
        score: _writingChecks.length / 3,
      ),
    );
    _persist();
    notifyListeners();
  }

  void startMockExam() {
    _mockTimer?.cancel();
    _mockActive = true;
    _mockSubmitted = false;
    _mockIndex = 0;
    _mockSecondsRemaining = _questions.length * 90;
    _mockAnswers.clear();
    _mockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_mockSecondsRemaining <= 0) {
        submitMockExam();
      } else {
        _mockSecondsRemaining--;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void selectMockAnswer(int answer) {
    if (!_mockActive || _mockSubmitted) return;
    _mockAnswers[_mockIndex] = answer;
    notifyListeners();
  }

  void setMockIndex(int index) {
    if (index < 0 || index >= _questions.length) return;
    _mockIndex = index;
    notifyListeners();
  }

  void submitMockExam() {
    if (!_mockActive || _mockSubmitted) return;
    _mockTimer?.cancel();
    _mockTimer = null;
    final sectionScores = <String, int>{};
    var correct = 0;
    for (var index = 0; index < _questions.length; index++) {
      final question = _questions[index];
      final value = _mockAnswers[index] == question.correctIndex ? 1 : 0;
      correct += value;
      sectionScores[question.type.label] =
          (sectionScores[question.type.label] ?? 0) + value;
    }
    final result = MockExamResult(
      id: 'mock-${_now().millisecondsSinceEpoch}',
      date: _now(),
      level: _level,
      totalScore: correct,
      maxScore: _questions.length,
      durationSeconds: (_questions.length * 90) - _mockSecondsRemaining,
      sectionScores: sectionScores,
    );
    _mockResults = [result, ..._mockResults].take(10).toList();
    _mockActive = false;
    _mockSubmitted = true;
    _recordEvent(
      StudyEvent(
        date: _now(),
        kind: 'mock',
        count: _questions.length,
        minutes: ((result.durationSeconds + 59) ~/ 60),
        score: result.maxScore == 0 ? 0 : result.totalScore / result.maxScore,
      ),
    );
    _persist();
    notifyListeners();
  }

  void resetMockExam() {
    _mockTimer?.cancel();
    _mockTimer = null;
    _mockActive = false;
    _mockSubmitted = false;
    _mockIndex = 0;
    _mockAnswers.clear();
    notifyListeners();
  }

  int mockAnswerFor(int index) => _mockAnswers[index] ?? -1;

  String exportBackup() => BackupCodec.encode(snapshot);

  BackupDecodeResult previewImport(String raw) => BackupCodec.decode(raw);

  void applyImportedSnapshot(LearningSnapshot imported) {
    _applySnapshot(imported);
    _persist();
    notifyListeners();
  }

  void resetProgress() {
    unawaited(_resetProgress());
  }

  Future<void> _resetProgress() async {
    await _store.clear();
    _level = ExamLevel.cet4;
    _remindersEnabled = true;
    _soundEnabled = true;
    _dailyTarget = 30;
    _targetDate = null;
    _vocabularyProgress = {};
    _mistakeReviewed = {};
    _events = [];
    _mockResults = [];
    _tasks = _repository.dailyTasks();
    _loadLevelData();
    notifyListeners();
  }

  @override
  void dispose() {
    _mockTimer?.cancel();
    super.dispose();
  }

  Future<void> _restore() async {
    final stored = await _store.load();
    if (stored != null) {
      _applySnapshot(stored);
      _storageMessage = null;
      notifyListeners();
    }
    _isRestored = true;
    notifyListeners();
  }

  void _applySnapshot(LearningSnapshot stored) {
    _level = stored.level;
    _remindersEnabled = stored.remindersEnabled;
    _soundEnabled = stored.soundEnabled;
    _dailyTarget = stored.dailyTarget;
    _targetDate = stored.targetDate;
    _vocabularyProgress = {...stored.vocabulary};
    _mistakeReviewed = {...stored.mistakeReviewed};
    _events = [...stored.events];
    _mockResults = [...stored.mockResults];
    _tasks = _repository.dailyTasks();
    _loadLevelData();
  }

  void _persist() {
    unawaited(_persistAsync());
  }

  Future<void> _persistAsync() async {
    try {
      await _store.save(snapshot);
    } on Object catch (_) {
      _storageMessage = '本地保存暂时失败，当前操作仍保留在本次会话中。';
    }
  }

  void _recordEvent(StudyEvent event) {
    _events = [..._events, event].take(200).toList();
  }

  void _loadLevelData() {
    _words = _repository.words(_level);
    _questions = _repository.questions(_level);
    _mistakes = _repository.mistakes(_level);
    _wordIndex = 0;
    _practiceIndex = 0;
    _selectedAnswer = null;
    _answerSubmitted = false;
    _practiceCorrect = 0;
  }

  void _updateTask(String id, int increment) {
    _tasks = _tasks.map((task) {
      if (task.id != id) return task;
      return task.copyWith(
        completed: (task.completed + increment).clamp(0, task.target),
      );
    }).toList();
  }
}

String _dateKey(DateTime date) => '${date.year}-${date.month}-${date.day}';
