import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/learning_models.dart';
import '../state/learning_controller.dart';
import '../widgets/learning_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.controller});

  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          const Text(
            '我的学习',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            '把节奏调成适合自己的样子',
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 18),
          AppCard(
            color: AppTheme.navy,
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppTheme.amber,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    'L',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '英语学习者',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '已连续学习 12 天 · 今日进度 68%',
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: '编辑资料',
                  onPressed: () {},
                  icon: const Icon(Icons.edit_outlined, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionTitle(title: '目标设置'),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: [
                _SettingRow(
                  icon: Icons.school_outlined,
                  title: '备考等级',
                  subtitle: '当前学习 ${controller.level.label}',
                  trailing: DropdownButton<ExamLevel>(
                    value: controller.level,
                    underline: const SizedBox.shrink(),
                    items: ExamLevel.values
                        .map(
                          (level) => DropdownMenuItem(
                            value: level,
                            child: Text(
                              level.label,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppTheme.blue,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (level) {
                      if (level != null) controller.setLevel(level);
                    },
                  ),
                ),
                const Divider(height: 22),
                _SettingRow(
                  icon: Icons.event_available_outlined,
                  title: '目标考试日',
                  subtitle: '还有 86 天，保持当前节奏',
                  trailing: TextButton(
                    onPressed: () => _pickDate(context),
                    child: const Text('2026 / 12 / 19'),
                  ),
                ),
                const Divider(height: 22),
                _SettingRow(
                  icon: Icons.flag_outlined,
                  title: '每日目标',
                  subtitle: '每天完成词汇与专项训练',
                  trailing: DropdownButton<int>(
                    value: controller.dailyTarget,
                    underline: const SizedBox.shrink(),
                    items: [15, 30, 45, 60]
                        .map(
                          (target) => DropdownMenuItem(
                            value: target,
                            child: Text(
                              '$target 分钟',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppTheme.blue,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (target) {
                      if (target != null) controller.setDailyTarget(target);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: '学习统计'),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: [
                const Row(
                  children: [
                    Expanded(
                      child: _ProfileStat(value: '7.8h', label: '本周学习'),
                    ),
                    Expanded(
                      child: _ProfileStat(value: '76%', label: '平均正确率'),
                    ),
                    Expanded(
                      child: _ProfileStat(value: '12', label: '连续天数'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                ChartBars(
                  values: [0.34, 0.58, 0.4, 0.76, 0.61, 0.84, 0.68],
                  labels: ['一', '二', '三', '四', '五', '六', '今'],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: '偏好设置'),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: [
                _SwitchRow(
                  icon: Icons.notifications_none_rounded,
                  title: '学习提醒',
                  subtitle: '每天 20:00 提醒完成目标',
                  value: controller.remindersEnabled,
                  onChanged: controller.setReminders,
                ),
                const Divider(height: 22),
                _SwitchRow(
                  icon: Icons.volume_up_outlined,
                  title: '答题音效',
                  subtitle: '提交答案后播放反馈音效',
                  value: controller.soundEnabled,
                  onChanged: controller.setSound,
                ),
                const Divider(height: 22),
                _SettingRow(
                  icon: Icons.dark_mode_outlined,
                  title: '显示主题',
                  subtitle: '跟随系统设置',
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.black38,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => _confirmReset(context),
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text('清除本地学习记录'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.coral,
              side: BorderSide(color: AppTheme.coral.withValues(alpha: 0.35)),
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Englishly · 本地学习助手 v0.1',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black38, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2028),
      initialDate: DateTime(2026, 12, 19),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('清除本地记录？'),
        content: const Text('词汇进度、练习状态和偏好设置都会恢复为初始状态。此操作无法撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('确认清除'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      controller.resetProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('本地学习记录已重置。')));
      }
    }
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppTheme.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.blue, size: 20),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: Colors.black45),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppTheme.amber.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.amber, size: 20),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: Colors.black45),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppTheme.blue,
        ),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.black45),
        ),
      ],
    );
  }
}
