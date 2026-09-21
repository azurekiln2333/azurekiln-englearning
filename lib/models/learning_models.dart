enum ExamLevel { cet4, cet6 }

extension ExamLevelLabel on ExamLevel {
  String get label => this == ExamLevel.cet4 ? 'CET-4' : 'CET-6';

  String get shortLabel => this == ExamLevel.cet4 ? '四级' : '六级';
}

enum WordMastery { newWord, uncertain, mastered }

extension WordMasteryLabel on WordMastery {
  String get label {
    switch (this) {
      case WordMastery.newWord:
        return '还不会';
      case WordMastery.uncertain:
        return '有点模糊';
      case WordMastery.mastered:
        return '已经掌握';
    }
  }
}

enum QuestionType { listening, reading, cloze, translation, writing }

extension QuestionTypeLabel on QuestionType {
  String get label {
    switch (this) {
      case QuestionType.listening:
        return '听力';
      case QuestionType.reading:
        return '阅读';
      case QuestionType.cloze:
        return '完形';
      case QuestionType.translation:
        return '翻译';
      case QuestionType.writing:
        return '写作';
    }
  }

  String get englishLabel {
    switch (this) {
      case QuestionType.listening:
        return 'LISTENING';
      case QuestionType.reading:
        return 'READING';
      case QuestionType.cloze:
        return 'CLOZE';
      case QuestionType.translation:
        return 'TRANSLATION';
      case QuestionType.writing:
        return 'WRITING';
    }
  }
}

class VocabularyWord {
  const VocabularyWord({
    required this.id,
    required this.word,
    required this.phonetic,
    required this.partOfSpeech,
    required this.meaning,
    required this.example,
    required this.level,
    this.mastery = WordMastery.newWord,
  });

  final String id;
  final String word;
  final String phonetic;
  final String partOfSpeech;
  final String meaning;
  final String example;
  final ExamLevel level;
  final WordMastery mastery;

  VocabularyWord copyWith({WordMastery? mastery}) {
    return VocabularyWord(
      id: id,
      word: word,
      phonetic: phonetic,
      partOfSpeech: partOfSpeech,
      meaning: meaning,
      example: example,
      level: level,
      mastery: mastery ?? this.mastery,
    );
  }
}

class PracticeQuestion {
  const PracticeQuestion({
    required this.id,
    required this.type,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.level,
  });

  final String id;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final ExamLevel level;
}

class MistakeItem {
  const MistakeItem({
    required this.id,
    required this.type,
    required this.prompt,
    required this.reason,
    this.reviewed = false,
  });

  final String id;
  final QuestionType type;
  final String prompt;
  final String reason;
  final bool reviewed;

  MistakeItem copyWith({bool? reviewed}) {
    return MistakeItem(
      id: id,
      type: type,
      prompt: prompt,
      reason: reason,
      reviewed: reviewed ?? this.reviewed,
    );
  }
}

class DailyTask {
  const DailyTask({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colorValue,
    required this.target,
    required this.completed,
  });

  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final int colorValue;
  final int target;
  final int completed;

  double get progress => target == 0 ? 0 : (completed / target).clamp(0, 1);

  DailyTask copyWith({int? completed}) {
    return DailyTask(
      id: id,
      title: title,
      subtitle: subtitle,
      icon: icon,
      colorValue: colorValue,
      target: target,
      completed: completed ?? this.completed,
    );
  }
}
