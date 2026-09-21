import 'package:flutter/foundation.dart';

import '../data/learning_repository.dart';
import '../models/learning_models.dart';

class LearningController extends ChangeNotifier {
  LearningController({LearningRepository? repository})
    : _repository = repository ?? LearningRepository() {
    _loadLevelData();
    _tasks = _repository.dailyTasks();
  }

  final LearningRepository _repository;
  ExamLevel _level = ExamLevel.cet4;
  int _selectedTab = 0;
  late List<VocabularyWord> _words;
  late List<PracticeQuestion> _questions;
  late List<MistakeItem> _mistakes;
  late List<DailyTask> _tasks;
  int _wordIndex = 0;
  int _practiceIndex = 0;
  int? _selectedAnswer;
  bool _answerSubmitted = false;
  int _practiceCorrect = 0;
  bool _remindersEnabled = true;
  bool _soundEnabled = true;
  int _dailyTarget = 30;

  ExamLevel get level => _level;
  int get selectedTab => _selectedTab;
  List<VocabularyWord> get words => List.unmodifiable(_words);
  List<PracticeQuestion> get questions => List.unmodifiable(_questions);
  List<MistakeItem> get mistakes => List.unmodifiable(_mistakes);
  List<DailyTask> get tasks => List.unmodifiable(_tasks);
  bool get remindersEnabled => _remindersEnabled;
  bool get soundEnabled => _soundEnabled;
  int get dailyTarget => _dailyTarget;
  int get wordIndex => _wordIndex;
  int get practiceIndex => _practiceIndex;
  int? get selectedAnswer => _selectedAnswer;
  bool get answerSubmitted => _answerSubmitted;
  int get practiceCorrect => _practiceCorrect;
  bool get isCurrentAnswerCorrect =>
      _selectedAnswer == _questions[_practiceIndex].correctIndex;
  VocabularyWord get currentWord => _words[_wordIndex];
  PracticeQuestion get currentQuestion => _questions[_practiceIndex];

  int get masteredWords =>
      _words.where((word) => word.mastery == WordMastery.mastered).length + 128;
  int get reviewQueue =>
      _words.where((word) => word.mastery != WordMastery.mastered).length + 12;
  double get todayProgress {
    if (_tasks.isEmpty) return 0;
    final total = _tasks.fold<int>(0, (sum, task) => sum + task.target);
    final completed = _tasks.fold<int>(0, (sum, task) => sum + task.completed);
    return completed / total;
  }

  void selectTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  void setLevel(ExamLevel level) {
    if (_level == level) return;
    _level = level;
    _loadLevelData();
    notifyListeners();
  }

  void rateCurrentWord(WordMastery mastery) {
    final current = currentWord;
    _words[_wordIndex] = current.copyWith(mastery: mastery);
    _updateTask('words', 1);
    if (_wordIndex < _words.length - 1) {
      _wordIndex++;
    } else {
      _wordIndex = 0;
    }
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
    notifyListeners();
  }

  void nextQuestion() {
    _practiceIndex = (_practiceIndex + 1) % _questions.length;
    _selectedAnswer = null;
    _answerSubmitted = false;
    notifyListeners();
  }

  void markMistakeReviewed(String id) {
    _mistakes = _mistakes.map((mistake) {
      return mistake.id == id ? mistake.copyWith(reviewed: true) : mistake;
    }).toList();
    notifyListeners();
  }

  void setReminders(bool value) {
    _remindersEnabled = value;
    notifyListeners();
  }

  void setSound(bool value) {
    _soundEnabled = value;
    notifyListeners();
  }

  void setDailyTarget(int target) {
    _dailyTarget = target;
    notifyListeners();
  }

  void resetProgress() {
    _loadLevelData();
    _tasks = _repository.dailyTasks();
    _remindersEnabled = true;
    _soundEnabled = true;
    notifyListeners();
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
