import 'dart:async';

import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class ListeningPracticeScreen extends StatelessWidget {
  const ListeningPracticeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              '听力精听',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppTheme.navy,
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              _WorkspaceIntro(
                icon: Icons.headphones_rounded,
                color: AppTheme.blue,
                eyebrow: 'LISTENING LAB',
                title: '听清楚，再听懂',
                subtitle: '先盲听，再打开文字核对。当前素材为本地文本演示。',
              ),
              const SizedBox(height: 16),
              AppCard(
                color: AppTheme.navy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppTheme.blue.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 27,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '短对话 01',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '校园生活 · 约 45 秒',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          '0:45',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: controller.listeningCompleted ? 1 : 0.35,
                        minHeight: 6,
                        color: AppTheme.amber,
                        backgroundColor: Colors.white12,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '音频资源未接入时，仍可用文本精听完成训练。',
                      style: TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Focus sentence',
                      style: TextStyle(
                        color: AppTheme.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'A good listener does not try to understand every single word; they listen for the speaker\'s intention.',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 18,
                        height: 1.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (controller.listeningHintVisible) ...[
                      const SizedBox(height: 12),
                      const Text(
                        '提示：注意 does not try to... 与 listen for... 的搭配。',
                        style: TextStyle(
                          color: AppTheme.amber,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (controller.listeningTranscriptVisible) ...[
                      const SizedBox(height: 15),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xffF3F6FB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          '好的听者不会试图理解每一个单词，而是会去听说话者的意图。',
                          style: TextStyle(color: Colors.black54, height: 1.45),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: controller.toggleListeningTranscript,
                    icon: Icon(
                      controller.listeningTranscriptVisible
                          ? Icons.visibility_off_outlined
                          : Icons.menu_book_outlined,
                    ),
                    label: Text(
                      controller.listeningTranscriptVisible ? '隐藏原文' : '查看原文',
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: controller.toggleListeningHint,
                    icon: const Icon(Icons.lightbulb_outline_rounded),
                    label: Text(
                      controller.listeningHintVisible ? '隐藏提示' : '给我提示',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  children: [
                    _CheckRow(
                      title: '我听懂了这句话的意思',
                      value: controller.listeningUnderstood,
                      onChanged: controller.setListeningUnderstood,
                    ),
                    const Divider(height: 22),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '完成后加入学习记录',
                            style: TextStyle(
                              color: AppTheme.navy,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (controller.listeningCompleted)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppTheme.mint,
                          )
                        else
                          FilledButton.icon(
                            onPressed: controller.completeListening,
                            icon: const Icon(Icons.done_rounded),
                            label: const Text('完成精听'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class TranslationPracticeScreen extends StatefulWidget {
  const TranslationPracticeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<TranslationPracticeScreen> createState() =>
      _TranslationPracticeScreenState();
}

class _TranslationPracticeScreenState extends State<TranslationPracticeScreen> {
  late final TextEditingController _draftController;

  @override
  void initState() {
    super.initState();
    _draftController = TextEditingController(
      text: widget.controller.translationDraft,
    );
  }

  @override
  void dispose() {
    _draftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              '翻译工作台',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppTheme.navy,
              ),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              const _WorkspaceIntro(
                icon: Icons.translate_rounded,
                color: AppTheme.mint,
                eyebrow: 'TRANSLATION STUDIO',
                title: '先表达，再对照',
                subtitle: '把关键词变成自己的句子，最后用参考答案复盘。',
              ),
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CET-6 · 城市发展',
                      style: TextStyle(
                        color: AppTheme.blue,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '近年来，越来越多的城市开始重视公共空间的建设。',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 20,
                        height: 1.45,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      '关键词',
                      style: TextStyle(color: Colors.black45, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children:
                          [
                                'in recent years',
                                'public space',
                                'attach importance to',
                              ]
                              .map(
                                (item) => Chip(
                                  label: Text(item),
                                  backgroundColor: AppTheme.mint.withValues(
                                    alpha: 0.12,
                                  ),
                                  labelStyle: const TextStyle(
                                    color: AppTheme.navy,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _draftController,
                minLines: 5,
                maxLines: 8,
                onChanged: controller.setTranslationDraft,
                decoration: const InputDecoration(
                  hintText: '在这里写下你的英文翻译...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: controller.toggleTranslationReference,
                    icon: Icon(
                      controller.translationReferenceVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                    label: Text(
                      controller.translationReferenceVisible ? '隐藏参考' : '查看参考',
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: () => _saveExpression(context),
                    icon: const Icon(Icons.bookmark_add_outlined),
                    label: const Text('收藏表达'),
                  ),
                ],
              ),
              if (controller.translationReferenceVisible) ...[
                const SizedBox(height: 12),
                AppCard(
                  color: const Color(0xffF1FAF7),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '参考表达',
                        style: TextStyle(
                          color: AppTheme.mint,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'In recent years, an increasing number of cities have attached importance to the construction of public spaces.',
                        style: TextStyle(
                          color: AppTheme.navy,
                          height: 1.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '完成自评',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: ['需要重写', '基本完成', '掌握']
                          .map(
                            (rating) => ChoiceChip(
                              label: Text(rating),
                              selected: controller.translationRating == rating,
                              onSelected: (_) =>
                                  controller.setTranslationRating(rating),
                              showCheckmark: false,
                              selectedColor: AppTheme.navy,
                              labelStyle: TextStyle(
                                color: controller.translationRating == rating
                                    ? Colors.white
                                    : AppTheme.navy,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: controller.translationCompleted
                            ? null
                            : controller.completeTranslation,
                        icon: const Icon(Icons.check_rounded),
                        label: Text(
                          controller.translationCompleted ? '已加入学习记录' : '完成本题',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _saveExpression(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已收藏表达：attach importance to...')),
    );
  }
}

class WritingPracticeScreen extends StatefulWidget {
  const WritingPracticeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<WritingPracticeScreen> createState() => _WritingPracticeScreenState();
}

class _WritingPracticeScreenState extends State<WritingPracticeScreen> {
  late final TextEditingController _draftController;
  Timer? _timer;
  int _remaining = 20 * 60;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _draftController = TextEditingController(
      text: widget.controller.writingDraft,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _draftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final checks = ['观点明确，有开头和结尾', '至少使用 2 个高级表达', '检查时态、单复数和拼写'];
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              '写作训练',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppTheme.navy,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    _formatTime(_remaining),
                    style: const TextStyle(
                      color: AppTheme.coral,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              const _WorkspaceIntro(
                icon: Icons.edit_note_rounded,
                color: AppTheme.coral,
                eyebrow: 'WRITING LAB',
                title: '写出结构，再写出亮点',
                subtitle: '这是本地自评工具，不冒充 AI 或人工评分。',
              ),
              const SizedBox(height: 16),
              AppCard(
                color: const Color(0xfffff7f2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '今日题目 · CET-4',
                      style: TextStyle(
                        color: AppTheme.coral,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Directions: For this part, you are allowed 30 minutes to write an essay on the importance of lifelong learning.',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 17,
                        height: 1.45,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: _toggleTimer,
                      icon: Icon(
                        _started
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(_started ? '暂停计时' : '开始 20 分钟计时'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _draftController,
                minLines: 9,
                maxLines: 16,
                onChanged: controller.setWritingDraft,
                decoration: const InputDecoration(
                  hintText: '先写提纲，再展开正文...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '交卷前自查',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...checks.map(
                      (check) => CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        value: controller.writingChecks.contains(check),
                        onChanged: (_) => controller.toggleWritingCheck(check),
                        title: Text(
                          check,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.navy,
                          ),
                        ),
                        activeColor: AppTheme.coral,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: AppTheme.amber,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        '建议表达：It is widely acknowledged that... / From my perspective...',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: '收藏表达',
                      onPressed: () {},
                      icon: const Icon(Icons.bookmark_add_outlined),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.writingCompleted
                      ? null
                      : controller.completeWriting,
                  icon: const Icon(Icons.fact_check_outlined),
                  label: Text(controller.writingCompleted ? '已完成自评' : '完成写作自评'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _toggleTimer() {
    setState(() => _started = !_started);
    if (_started) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (_remaining <= 0) {
          _timer?.cancel();
          setState(() => _started = false);
        } else {
          setState(() => _remaining--);
        }
      });
    } else {
      _timer?.cancel();
    }
  }

  String _formatTime(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class MockExamScreen extends StatelessWidget {
  const MockExamScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final question = controller.questions[controller.mockIndex];
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              '迷你模拟考',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppTheme.navy,
              ),
            ),
            actions: [
              if (controller.mockActive)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Text(
                      _formatTime(controller.mockSecondsRemaining),
                      style: const TextStyle(
                        color: AppTheme.coral,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              if (!controller.mockActive && !controller.mockSubmitted)
                _MockStartCard(controller: controller)
              else if (controller.mockSubmitted)
                _MockResult(controller: controller)
              else ...[
                Row(
                  children: [
                    Text(
                      '第 ${controller.mockIndex + 1} / ${controller.questions.length} 题',
                      style: const TextStyle(
                        color: AppTheme.navy,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${controller.mockAnswersCount} 已作答',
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
                  value:
                      (controller.mockIndex + 1) / controller.questions.length,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(8),
                  color: AppTheme.blue,
                  backgroundColor: AppTheme.blue.withValues(alpha: 0.12),
                ),
                const SizedBox(height: 14),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question.type.label,
                        style: const TextStyle(
                          color: AppTheme.blue,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        question.prompt,
                        style: const TextStyle(
                          color: AppTheme.navy,
                          fontSize: 18,
                          height: 1.45,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ...List.generate(
                        question.options.length,
                        (index) => _MockOption(
                          index: index,
                          text: question.options[index],
                          selected:
                              controller.mockAnswerFor(controller.mockIndex) ==
                              index,
                          onTap: () => controller.selectMockAnswer(index),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            onPressed: controller.mockIndex == 0
                                ? null
                                : () => controller.setMockIndex(
                                    controller.mockIndex - 1,
                                  ),
                            icon: const Icon(Icons.arrow_back_rounded),
                            label: const Text('上一题'),
                          ),
                          const Spacer(),
                          FilledButton.icon(
                            onPressed:
                                controller.mockIndex ==
                                    controller.questions.length - 1
                                ? () => _confirmSubmit(context)
                                : () => controller.setMockIndex(
                                    controller.mockIndex + 1,
                                  ),
                            icon: Icon(
                              controller.mockIndex ==
                                      controller.questions.length - 1
                                  ? Icons.flag_rounded
                                  : Icons.arrow_forward_rounded,
                            ),
                            label: Text(
                              controller.mockIndex ==
                                      controller.questions.length - 1
                                  ? '交卷'
                                  : '下一题',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '答题卡',
                        style: TextStyle(
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(
                          controller.questions.length,
                          (index) => InkWell(
                            onTap: () => controller.setMockIndex(index),
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              width: 38,
                              height: 34,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: controller.mockAnswerFor(index) >= 0
                                    ? AppTheme.blue
                                    : const Color(0xffF0F2F6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: controller.mockAnswerFor(index) >= 0
                                      ? Colors.white
                                      : Colors.black45,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmSubmit(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('确认交卷？'),
        content: Text(
          '当前已作答 ${controller.mockAnswersCount} / ${controller.questions.length} 题，交卷后将生成本地结果。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('继续检查'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('确认交卷'),
          ),
        ],
      ),
    );
    if (confirmed == true) controller.submitMockExam();
  }

  String _formatTime(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class _MockStartCard extends StatelessWidget {
  const _MockStartCard({required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _WorkspaceIntro(
          icon: Icons.timer_rounded,
          color: AppTheme.coral,
          eyebrow: 'MOCK EXAM',
          title: '用一次完整流程检验状态',
          subtitle: '短版本地模拟考，包含答题卡、倒计时和分区结果。',
        ),
        const SizedBox(height: 16),
        AppCard(
          color: AppTheme.navy,
          child: Column(
            children: [
              const Icon(
                Icons.assignment_turned_in_outlined,
                color: AppTheme.amber,
                size: 46,
              ),
              const SizedBox(height: 14),
              const Text(
                '本次模拟考',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                '${controller.questions.length} 道题 · ${controller.questions.length * 90 ~/ 60} 分钟 · ${controller.level.label}',
                style: const TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.startMockExam,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('开始模拟考'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.amber,
                    foregroundColor: AppTheme.navy,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (controller.mockResults.isNotEmpty) ...[
          const SizedBox(height: 18),
          const SectionTitle(title: '最近成绩'),
          const SizedBox(height: 10),
          ...controller.mockResults
              .take(3)
              .map(
                (result) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AppCard(
                    child: Row(
                      children: [
                        const Icon(Icons.history_rounded, color: AppTheme.blue),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${result.level.label} 模拟考 · ${result.date.month}/${result.date.day}',
                            style: const TextStyle(
                              color: AppTheme.navy,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${result.totalScore}/${result.maxScore}',
                          style: const TextStyle(
                            color: AppTheme.blue,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ],
    );
  }
}

class _MockResult extends StatelessWidget {
  const _MockResult({required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final result = controller.mockResults.isEmpty
        ? null
        : controller.mockResults.first;
    if (result == null) {
      return const EmptyState(
        icon: Icons.analytics_outlined,
        title: '还没有模拟考结果',
        subtitle: '完成一次模拟考后，这里会生成分区报告。',
      );
    }
    final ratio = result.maxScore == 0
        ? 0.0
        : result.totalScore / result.maxScore;
    return Column(
      children: [
        AppCard(
          color: AppTheme.navy,
          child: Column(
            children: [
              const Text('本次结果', style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 8),
              Text(
                '${(ratio * 100).round()} 分',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '${result.totalScore} / ${result.maxScore} 正确',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
                color: AppTheme.amber,
                backgroundColor: Colors.white12,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const SectionTitle(title: '分区表现'),
        const SizedBox(height: 10),
        AppCard(
          child: Column(
            children: result.sectionScores.entries
                .map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: SkillBar(
                      label: entry.key,
                      value: entry.value / 1,
                      color: entry.value > 0 ? AppTheme.mint : AppTheme.coral,
                      detail: '${entry.value} 题正确',
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: controller.resetMockExam,
            icon: const Icon(Icons.replay_rounded),
            label: const Text('再来一次'),
          ),
        ),
      ],
    );
  }
}

class _MockOption extends StatelessWidget {
  const _MockOption({
    required this.index,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final int index;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected
                ? AppTheme.blue.withValues(alpha: 0.1)
                : Colors.white,
            border: Border.all(
              color: selected ? AppTheme.blue : const Color(0xffE2E6ED),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppTheme.blue : const Color(0xffF0F2F6),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.black45,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: AppTheme.navy,
                    fontSize: 13,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkspaceIntro extends StatelessWidget {
  const _WorkspaceIntro({
    required this.icon,
    required this.color,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 25),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.navy,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          value
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          color: value ? AppTheme.mint : Colors.black26,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppTheme.mint,
        ),
      ],
    );
  }
}
