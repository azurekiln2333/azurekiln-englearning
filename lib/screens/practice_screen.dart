import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../screens/study_workspaces.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final question = controller.currentQuestion;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  '专项训练',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.navy,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.navy,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  controller.level.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            '从薄弱项开始，把每次练习都变成分数',
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 18),
          _PracticeTypeRow(controller: controller),
          const SizedBox(height: 18),
          AppCard(
            color: AppTheme.navy,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const Icon(Icons.timer_outlined, color: AppTheme.amber),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '今日模拟热身',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '5 个小节 · 预计 18 分钟',
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MockExamScreen(controller: controller),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white38),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text('查看'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Text(
                '今日练习',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const Spacer(),
              Text(
                '${controller.practiceCorrect} / ${controller.practiceIndex + 1} 正确',
                style: const TextStyle(
                  color: AppTheme.blue,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          LinearProgressIndicator(
            value: (controller.practiceIndex + 1) / controller.questions.length,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
            color: AppTheme.blue,
            backgroundColor: AppTheme.blue.withValues(alpha: 0.12),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.blue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        question.type.label,
                        style: const TextStyle(
                          color: AppTheme.blue,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Q${controller.practiceIndex + 1}',
                      style: const TextStyle(
                        color: Colors.black38,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  question.prompt,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.45,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(
                  question.options.length,
                  (index) => _OptionTile(
                    index: index,
                    label: question.options[index],
                    selected: controller.selectedAnswer == index,
                    correct:
                        controller.answerSubmitted &&
                        index == question.correctIndex,
                    wrong:
                        controller.answerSubmitted &&
                        controller.selectedAnswer == index &&
                        index != question.correctIndex,
                    onTap: () => controller.selectAnswer(index),
                  ),
                ),
                if (controller.answerSubmitted) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color:
                          (controller.isCurrentAnswerCorrect
                                  ? AppTheme.mint
                                  : AppTheme.coral)
                              .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          controller.isCurrentAnswerCorrect
                              ? Icons.check_circle_rounded
                              : Icons.info_outline_rounded,
                          color: controller.isCurrentAnswerCorrect
                              ? AppTheme.mint
                              : AppTheme.coral,
                          size: 19,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            controller.isCurrentAnswerCorrect
                                ? '回答正确！${question.explanation}'
                                : '再想想：${question.explanation}',
                            style: const TextStyle(
                              fontSize: 12,
                              height: 1.45,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.navy,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: controller.answerSubmitted
                        ? controller.nextQuestion
                        : (controller.selectedAnswer == null
                              ? null
                              : controller.submitAnswer),
                    icon: Icon(
                      controller.answerSubmitted
                          ? Icons.arrow_forward_rounded
                          : Icons.check_rounded,
                    ),
                    label: Text(controller.answerSubmitted ? '下一题' : '提交答案'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.navy,
                      minimumSize: const Size.fromHeight(46),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionTitle(title: '训练统计'),
          const SizedBox(height: 10),
          Row(
            children: [
              MetricTile(
                label: '正确率',
                value: '76%',
                caption: '较上次 +8%',
                icon: Icons.track_changes_rounded,
                color: AppTheme.mint,
              ),
              const SizedBox(width: 10),
              MetricTile(
                label: '平均用时',
                value: '42s',
                caption: '目标 50s 内',
                icon: Icons.speed_rounded,
                color: AppTheme.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PracticeTypeRow extends StatelessWidget {
  const _PracticeTypeRow({required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final types = [
      QuestionType.listening,
      QuestionType.reading,
      QuestionType.cloze,
      QuestionType.translation,
      QuestionType.writing,
    ];
    return SizedBox(
      height: 82,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: types.length,
        separatorBuilder: (_, index) => const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final type = types[index];
          final icons = [
            Icons.headphones_rounded,
            Icons.menu_book_rounded,
            Icons.space_bar_rounded,
            Icons.translate_rounded,
            Icons.edit_note_rounded,
          ];
          return InkWell(
            onTap: () {
              final screen = switch (type) {
                QuestionType.listening => ListeningPracticeScreen(
                  controller: controller,
                ),
                QuestionType.translation => TranslationPracticeScreen(
                  controller: controller,
                ),
                QuestionType.writing => WritingPracticeScreen(
                  controller: controller,
                ),
                _ => null,
              };
              if (screen != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => screen),
                );
              }
            },
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 82,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: index == 1 ? AppTheme.blue : const Color(0xffEEF0F5),
                  width: index == 1 ? 1.5 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icons[index],
                    color: index == 1 ? AppTheme.blue : AppTheme.navy,
                    size: 23,
                  ),
                  const SizedBox(height: 7),
                  Text(
                    type.label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.navy,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.index,
    required this.label,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final int index;
  final String label;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = correct
        ? AppTheme.mint
        : wrong
        ? AppTheme.coral
        : selected
        ? AppTheme.blue
        : const Color(0xffE6EAF1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: color.withValues(
              alpha: correct || wrong || selected ? 0.1 : 0.02,
            ),
            border: Border.all(
              color: color,
              width: selected || correct || wrong ? 1.4 : 1,
            ),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(
                    alpha: selected || correct || wrong ? 0.16 : 0.08,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontSize: 13,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (correct)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppTheme.mint,
                  size: 19,
                ),
              if (wrong)
                const Icon(
                  Icons.cancel_rounded,
                  color: AppTheme.coral,
                  size: 19,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
