import '../models/learning_models.dart';

class LearningRepository {
  List<VocabularyWord> words(ExamLevel level) {
    final allWords = <VocabularyWord>[
      const VocabularyWord(
        id: 'sustainable',
        word: 'sustainable',
        phonetic: '/səˈsteɪnəbəl/',
        partOfSpeech: 'adj.',
        meaning: '可持续的；合理利用的',
        example: 'We need a sustainable way to grow the economy.',
        level: ExamLevel.cet4,
      ),
      const VocabularyWord(
        id: 'enhance',
        word: 'enhance',
        phonetic: '/ɪnˈhæns/',
        partOfSpeech: 'v.',
        meaning: '提高；增强；改善',
        example: 'Reading aloud can enhance your sense of rhythm.',
        level: ExamLevel.cet4,
      ),
      const VocabularyWord(
        id: 'perspective',
        word: 'perspective',
        phonetic: '/pərˈspektɪv/',
        partOfSpeech: 'n.',
        meaning: '观点；看法；远景',
        example: 'Travel gives students a broader perspective.',
        level: ExamLevel.cet4,
      ),
      const VocabularyWord(
        id: 'allocate',
        word: 'allocate',
        phonetic: '/ˈæləkeɪt/',
        partOfSpeech: 'v.',
        meaning: '分配；分派',
        example: 'Allocate a few minutes each day to review.',
        level: ExamLevel.cet6,
      ),
      const VocabularyWord(
        id: 'ambiguous',
        word: 'ambiguous',
        phonetic: '/æmˈbɪɡjuəs/',
        partOfSpeech: 'adj.',
        meaning: '模棱两可的；含糊不清的',
        example: 'The wording of the question is deliberately ambiguous.',
        level: ExamLevel.cet6,
      ),
      const VocabularyWord(
        id: 'resilience',
        word: 'resilience',
        phonetic: '/rɪˈzɪliəns/',
        partOfSpeech: 'n.',
        meaning: '韧性；恢复力',
        example: 'Small wins build resilience during exam preparation.',
        level: ExamLevel.cet6,
      ),
    ];
    return allWords.where((word) => word.level == level).toList();
  }

  List<PracticeQuestion> questions(ExamLevel level) {
    final questions = <PracticeQuestion>[
      const PracticeQuestion(
        id: 'reading-01',
        type: QuestionType.reading,
        prompt:
            'According to the passage, what makes a learning habit sustainable?',
        options: [
          'Its difficulty',
          'Its consistency',
          'Its cost',
          'Its popularity',
        ],
        correctIndex: 1,
        explanation:
            'The passage emphasizes a small, repeatable routine rather than a difficult one-time effort.',
        level: ExamLevel.cet4,
      ),
      const PracticeQuestion(
        id: 'listening-01',
        type: QuestionType.listening,
        prompt:
            'What does the speaker suggest students do before listening practice?',
        options: [
          'Read the choices',
          'Memorize every word',
          'Skip the title',
          'Translate aloud',
        ],
        correctIndex: 0,
        explanation:
            'Previewing the choices helps you predict the listening context and focus on key information.',
        level: ExamLevel.cet4,
      ),
      const PracticeQuestion(
        id: 'cloze-01',
        type: QuestionType.cloze,
        prompt:
            'A clear weekly plan helps learners ___ their limited attention wisely.',
        options: ['allocate', 'hesitate', 'imitate', 'withdraw'],
        correctIndex: 0,
        explanation:
            'Allocate means to distribute something for a particular purpose.',
        level: ExamLevel.cet6,
      ),
      const PracticeQuestion(
        id: 'translation-01',
        type: QuestionType.translation,
        prompt: 'Translate: 规律的复习比临时突击更能增强长期记忆。',
        options: [
          'Regular review enhances long-term memory better than last-minute cramming.',
          'Review is a memory that should be regular and last minute.',
          'Long-term memory can only be enhanced by difficult exams.',
          'Last-minute review is the most sustainable learning method.',
        ],
        correctIndex: 0,
        explanation:
            'The sentence uses “regular review”, “enhance long-term memory”, and “last-minute cramming”.',
        level: ExamLevel.cet6,
      ),
    ];
    return questions.where((question) => question.level == level).toList();
  }

  List<MistakeItem> mistakes(ExamLevel level) {
    final mistakes = <MistakeItem>[
      const MistakeItem(
        id: 'mistake-reading-01',
        type: QuestionType.reading,
        prompt: 'The best title for the passage is most likely...',
        reason: '定位信息不完整，忽略了段落首尾的转折关系。',
      ),
      const MistakeItem(
        id: 'mistake-cloze-01',
        type: QuestionType.cloze,
        prompt: 'The committee decided to ___ more resources to the project.',
        reason: '词义辨析：allocate 表示“分配”，不要和 locate 混淆。',
        reviewed: true,
      ),
    ];
    return level == ExamLevel.cet4 ? mistakes.take(1).toList() : mistakes;
  }

  List<DailyTask> dailyTasks() {
    return const [
      DailyTask(
        id: 'words',
        title: '词汇巩固',
        subtitle: '掌握 30 个高频词',
        icon: 'A',
        colorValue: 0xffF4B942,
        target: 30,
        completed: 18,
      ),
      DailyTask(
        id: 'listening',
        title: '听力精听',
        subtitle: '完成 2 个短对话',
        icon: '耳',
        colorValue: 0xff4E8DF7,
        target: 2,
        completed: 1,
      ),
      DailyTask(
        id: 'reading',
        title: '阅读训练',
        subtitle: '完成 1 篇仔细阅读',
        icon: '阅',
        colorValue: 0xff46B892,
        target: 1,
        completed: 0,
      ),
      DailyTask(
        id: 'practice',
        title: '真题热身',
        subtitle: '完成 10 道专项题',
        icon: '✓',
        colorValue: 0xffEF7662,
        target: 10,
        completed: 6,
      ),
    ];
  }
}
