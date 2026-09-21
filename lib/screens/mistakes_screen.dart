import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class MistakesScreen extends StatefulWidget {
  const MistakesScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  State<MistakesScreen> createState() => _MistakesScreenState();
}

class _MistakesScreenState extends State<MistakesScreen> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final all = widget.controller.mistakes;
    final items = _filter == 0
        ? all
        : all
              .where((item) => _filter == 1 ? !item.reviewed : item.reviewed)
              .toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  '错题复盘',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.navy,
                  ),
                ),
              ),
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppTheme.coral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${all.where((item) => !item.reviewed).length}',
                  style: const TextStyle(
                    color: AppTheme.coral,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            '错题不是负担，它是下一次提分的路线图',
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 19),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(
                  label: '全部 ${all.length}',
                  selected: _filter == 0,
                  onTap: () => setState(() => _filter = 0),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: '待复习 ${all.where((item) => !item.reviewed).length}',
                  selected: _filter == 1,
                  onTap: () => setState(() => _filter = 1),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: '已掌握 ${all.where((item) => item.reviewed).length}',
                  selected: _filter == 2,
                  onTap: () => setState(() => _filter = 2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (items.isEmpty)
            const EmptyState(
              icon: Icons.auto_awesome_rounded,
              title: '这个分类已经清空',
              subtitle: '继续保持，新的错题会在练习后自动出现。',
            ),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _MistakeCard(
                item: item,
                onReview: () => widget.controller.markMistakeReviewed(item.id),
              ),
            ),
          ),
          const SizedBox(height: 10),
          AppCard(
            color: AppTheme.navy,
            child: Row(
              children: [
                const Icon(
                  Icons.psychology_alt_rounded,
                  color: AppTheme.amber,
                  size: 28,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '错题复盘建议',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '先说出错因，再重新做一遍，不要只记答案。',
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: '查看建议',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppTheme.navy,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppTheme.navy,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      side: BorderSide(
        color: selected ? AppTheme.navy : const Color(0xffE1E6EF),
      ),
      backgroundColor: Colors.white,
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
    );
  }
}

class _MistakeCard extends StatelessWidget {
  const _MistakeCard({required this.item, required this.onReview});

  final MistakeItem item;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: AppTheme.coral.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.type.label,
                  style: const TextStyle(
                    color: AppTheme.coral,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                item.reviewed ? '已复盘' : '待复盘',
                style: TextStyle(
                  color: item.reviewed ? AppTheme.mint : AppTheme.coral,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.prompt,
            style: const TextStyle(
              color: AppTheme.navy,
              fontWeight: FontWeight.w800,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.reason,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              TextButton.icon(
                onPressed: onReview,
                icon: Icon(
                  item.reviewed ? Icons.refresh_rounded : Icons.check_rounded,
                  size: 17,
                ),
                label: Text(item.reviewed ? '再次练习' : '标记已复盘'),
              ),
              const Spacer(),
              IconButton(
                tooltip: '更多',
                onPressed: () {},
                icon: const Icon(
                  Icons.more_horiz_rounded,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
