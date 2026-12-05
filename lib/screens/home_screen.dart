import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: AppTheme.amber,
                child: Text(
                  'L',
                  style: TextStyle(
                    color: AppTheme.navy,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '早上好，学习者',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    SizedBox(height: 3),
                    Text(
                      '今天也要稳稳提分',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.navy,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: '通知',
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: AppTheme.navy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _HeroCard(controller: controller),
          const SizedBox(height: 16),
          Row(
            children: [
              MetricTile(
                label: '连续学习',
                value: '${controller.completedStudyItems}',
                caption: '累计完成项目',
                icon: Icons.local_fire_department_rounded,
                color: AppTheme.coral,
              ),
              const SizedBox(width: 10),
              MetricTile(
                label: '已掌握',
                value: '${controller.masteredWords}',
                caption: '含本地学习记录',
                icon: Icons.auto_awesome_rounded,
                color: AppTheme.amber,
              ),
              const SizedBox(width: 10),
              MetricTile(
                label: '待复习',
                value: '${controller.reviewQueue}',
                caption: '建议今天完成',
                icon: Icons.replay_rounded,
                color: AppTheme.blue,
              ),
            ],
          ),
          const SizedBox(height: 24),
          AppCard(
            color: const Color(0xffEEF5FF),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppTheme.blue.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.replay_circle_filled_rounded,
                    color: AppTheme.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '今日复习队列',
                        style: TextStyle(
                          color: AppTheme.navy,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        controller.reviewQueue == 0
                            ? '太棒了，今天没有到期词汇。'
                            : '${controller.reviewQueue} 个词汇已经到期，先复习它们。',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () => controller.selectTab(1),
                  child: const Text('去复习'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: '今日学习计划',
            action: '调整目标',
            onAction: () => controller.selectTab(4),
          ),
          const SizedBox(height: 10),
          ...controller.tasks.map(
            (task) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TaskProgressCard(
                task: task,
                onTap: () => _openTask(context, task),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SectionTitle(
            title: '能力雷达',
            action: '查看分析',
            onAction: () => controller.selectTab(4),
          ),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: [
                SkillBar(
                  label: '词汇基础',
                  value: 0.72,
                  color: AppTheme.amber,
                  detail: '72% · 良好',
                ),
                SkillBar(
                  label: '听力理解',
                  value: 0.48,
                  color: AppTheme.blue,
                  detail: '48% · 待加强',
                ),
                SkillBar(
                  label: '阅读速度',
                  value: 0.66,
                  color: AppTheme.mint,
                  detail: '66% · 稳步上升',
                ),
                SkillBar(
                  label: '翻译表达',
                  value: 0.38,
                  color: AppTheme.coral,
                  detail: '38% · 新发现',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionTitle(title: '最近动态'),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: const [
                _TimelineItem(
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.mint,
                  title: '完成 18 个词汇复习',
                  time: '今天 08:42',
                ),
                _TimelineItem(
                  icon: Icons.headphones_rounded,
                  color: AppTheme.blue,
                  title: '听力精听 1 / 2',
                  time: '昨天 21:16',
                ),
                _TimelineItem(
                  icon: Icons.flag_rounded,
                  color: AppTheme.amber,
                  title: '设置考试目标：2026 年 12 月',
                  time: '周一 19:04',
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '本地学习数据 · 无需联网即可继续',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.black38),
          ),
        ],
      ),
    );
  }

  void _openTask(BuildContext context, DailyTask task) {
    if (task.id == 'words') {
      controller.selectTab(1);
      return;
    }
    if (task.id == 'practice') {
      controller.selectTab(2);
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppTheme.navy,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '这是一个本地学习入口，后续可以接入完整的${task.title}内容包。',
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('开始今日任务'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LevelSwitcher(
                value: controller.level,
                onChanged: controller.setLevel,
              ),
              const Spacer(),
              const Icon(
                Icons.cloud_done_rounded,
                size: 18,
                color: Colors.white54,
              ),
              const SizedBox(width: 5),
              const Text(
                '本地模式',
                style: TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            '今日完成度',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(controller.todayProgress * 100).round()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              const SizedBox(width: 10),
              const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text(
                  '比昨天早了 16 分钟',
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: controller.todayProgress,
              minHeight: 8,
              color: AppTheme.amber,
              backgroundColor: Colors.white12,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => controller.selectTab(1),
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.amber,
              foregroundColor: AppTheme.navy,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '继续词汇学习',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.time,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppTheme.navy,
              ),
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: Colors.black38, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
