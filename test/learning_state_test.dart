import 'package:flutter_test/flutter_test.dart';

import 'package:englearning/data/backup_codec.dart';
import 'package:englearning/data/local_learning_store.dart';
import 'package:englearning/data/review_scheduler.dart';
import 'package:englearning/models/learning_models.dart';
import 'package:englearning/models/study_state.dart';
import 'package:englearning/state/learning_controller.dart';

void main() {
  final now = DateTime(2026, 9, 22, 9, 30);

  test(
    'backup codec round-trips user state and rejects unsupported versions',
    () {
      final snapshot = LearningSnapshot(
        level: ExamLevel.cet6,
        dailyTarget: 45,
        vocabulary: {
          'allocate': VocabularyProgress(
            mastery: WordMastery.mastered,
            favorite: true,
            reviewCount: 2,
            lastReviewed: now,
            nextReview: now.add(const Duration(days: 7)),
          ),
        },
        events: [
          StudyEvent(date: now, kind: 'word', count: 1, minutes: 2, score: 1),
        ],
      );

      final decoded = BackupCodec.decode(BackupCodec.encode(snapshot));
      expect(decoded.isValid, isTrue);
      expect(decoded.snapshot!.level, ExamLevel.cet6);
      expect(decoded.snapshot!.vocabulary['allocate']!.favorite, isTrue);
      expect(decoded.snapshot!.events.single.minutes, 2);

      final invalid = BackupCodec.decode('{"version":99}');
      expect(invalid.isValid, isFalse);
      expect(invalid.error, contains('Unsupported backup version'));
    },
  );

  test('review scheduler creates deterministic future dates', () {
    final first = ReviewScheduler.rate(
      previous: const VocabularyProgress(),
      mastery: WordMastery.uncertain,
      now: now,
    );
    final second = ReviewScheduler.rate(
      previous: first,
      mastery: WordMastery.mastered,
      now: now,
    );

    expect(first.reviewCount, 1);
    expect(first.nextReview, DateTime(2026, 9, 23));
    expect(second.reviewCount, 2);
    expect(second.nextReview, DateTime(2026, 9, 29));
  });

  test(
    'controller restores, searches, favorites, and persists local progress',
    () async {
      final store = MemoryLearningStore(
        LearningSnapshot(
          level: ExamLevel.cet6,
          vocabulary: {'allocate': const VocabularyProgress(favorite: true)},
        ),
      );
      final controller = LearningController(store: store, now: () => now);
      addTearDown(controller.dispose);
      await controller.ready;

      expect(controller.currentWord.word, 'allocate');
      expect(controller.favoriteCount, 1);
      controller.setSearchQuery('分配');
      expect(
        controller.filteredWords.map((word) => word.word),
        contains('allocate'),
      );
      controller.rateWord('allocate', WordMastery.mastered);
      await Future<void>.delayed(Duration.zero);

      expect(store.saved!.vocabulary['allocate']!.reviewCount, 1);
      expect(
        store.saved!.vocabulary['allocate']!.nextReview,
        DateTime(2026, 9, 25),
      );
    },
  );

  test('mock exam scores answers and records a result', () async {
    final controller = LearningController(
      store: MemoryLearningStore(),
      now: () => now,
    );
    addTearDown(controller.dispose);
    await controller.ready;
    controller.startMockExam();
    for (var index = 0; index < controller.questions.length; index++) {
      controller.setMockIndex(index);
      controller.selectMockAnswer(controller.questions[index].correctIndex);
    }
    controller.submitMockExam();

    expect(controller.mockSubmitted, isTrue);
    expect(
      controller.mockResults.single.totalScore,
      controller.questions.length,
    );
    expect(controller.mockResults.single.maxScore, controller.questions.length);
  });
}

class MemoryLearningStore implements LearningStore {
  MemoryLearningStore([this.saved]);

  LearningSnapshot? saved;

  @override
  Future<LearningSnapshot?> load() async => saved;

  @override
  Future<bool> save(LearningSnapshot snapshot) async {
    saved = snapshot;
    return true;
  }

  @override
  Future<bool> clear() async {
    saved = null;
    return true;
  }
}
