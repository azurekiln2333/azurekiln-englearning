import '../models/learning_models.dart';
import '../models/study_state.dart';

class ReviewScheduler {
  static VocabularyProgress rate({
    required VocabularyProgress previous,
    required WordMastery mastery,
    required DateTime now,
  }) {
    final reviewCount = previous.reviewCount + 1;
    final intervals = switch (mastery) {
      WordMastery.newWord => const [1, 1, 3, 7],
      WordMastery.uncertain => const [1, 3, 7, 14],
      WordMastery.mastered => const [3, 7, 14, 30],
    };
    final interval =
        intervals[(reviewCount - 1).clamp(0, intervals.length - 1)];
    final reviewDate = DateTime(
      now.year,
      now.month,
      now.day,
    ).add(Duration(days: interval));
    return previous.copyWith(
      mastery: mastery,
      reviewCount: reviewCount,
      lastReviewed: now,
      nextReview: reviewDate,
    );
  }
}
