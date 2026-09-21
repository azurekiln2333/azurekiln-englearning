import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final word = controller.currentWord;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          const Text(
            '词汇学习',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '一组一组掌握，比一次背完更有效',
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  '今日词汇 · ${controller.level.label}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                ),
              ),
              Text(
                '${controller.wordIndex + 1} / ${controller.words.length}',
                style: const TextStyle(
                  color: AppTheme.blue,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (controller.wordIndex + 1) / controller.words.length,
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
            color: AppTheme.blue,
            backgroundColor: AppTheme.blue.withValues(alpha: 0.12),
          ),
          const SizedBox(height: 14),
          AppCard(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      word.partOfSpeech,
                      style: const TextStyle(
                        color: AppTheme.blue,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: '播放发音',
                      onPressed: () => _showAudioTip(context),
                      icon: const Icon(
                        Icons.volume_up_rounded,
                        color: AppTheme.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  word.word,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.navy,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  word.phonetic,
                  style: const TextStyle(color: Colors.black45, fontSize: 14),
                ),
                const SizedBox(height: 22),
                Text(
                  word.meaning,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xffF3F6FB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '“${word.example}”',
                    style: const TextStyle(
                      color: AppTheme.navy,
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '认识这个词吗？选择后会自动进入下一个词。',
                  style: TextStyle(fontSize: 12, color: Colors.black45),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _RatingButton(
                        label: '还不会',
                        icon: Icons.close_rounded,
                        color: AppTheme.coral,
                        onTap: () =>
                            controller.rateCurrentWord(WordMastery.newWord),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _RatingButton(
                        label: '有点模糊',
                        icon: Icons.remove_rounded,
                        color: AppTheme.amber,
                        onTap: () =>
                            controller.rateCurrentWord(WordMastery.uncertain),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _RatingButton(
                        label: '已掌握',
                        icon: Icons.check_rounded,
                        color: AppTheme.mint,
                        onTap: () =>
                            controller.rateCurrentWord(WordMastery.mastered),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MiniAction(
                  icon: Icons.bookmark_border_rounded,
                  label: '收藏生词',
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MiniAction(
                  icon: Icons.history_rounded,
                  label: '${controller.reviewQueue} 个待复习',
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SectionTitle(title: '学习建议'),
          const SizedBox(height: 10),
          AppCard(
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppTheme.amber.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: AppTheme.amber,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    '把例句朗读三遍，再用自己的话造一个句子，记忆会更牢。',
                    style: TextStyle(
                      color: AppTheme.navy,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAudioTip(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('本地演示：发音资源将在音频包接入后可播放。')));
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.35)),
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 18),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  const _MiniAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppTheme.navy,
        side: const BorderSide(color: Color(0xffE0E5EF)),
        padding: const EdgeInsets.symmetric(vertical: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      ),
    );
  }
}
