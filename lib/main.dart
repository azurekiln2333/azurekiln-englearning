import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/mistakes_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/profile_screen.dart';
import 'state/learning_controller.dart';

void main() {
  runApp(const EnglishlyApp());
}

class EnglishlyApp extends StatefulWidget {
  const EnglishlyApp({super.key});

  @override
  State<EnglishlyApp> createState() => _EnglishlyAppState();
}

class _EnglishlyAppState extends State<EnglishlyApp> {
  late final LearningController controller;

  @override
  void initState() {
    super.initState();
    controller = LearningController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Englishly',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: EnglishlyShell(controller: controller),
    );
  }
}

class EnglishlyShell extends StatelessWidget {
  const EnglishlyShell({super.key, required this.controller});

  final LearningController controller;

  static const destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: '首页',
    ),
    NavigationDestination(
      icon: Icon(Icons.style_outlined),
      selectedIcon: Icon(Icons.style_rounded),
      label: '学习',
    ),
    NavigationDestination(
      icon: Icon(Icons.quiz_outlined),
      selectedIcon: Icon(Icons.quiz_rounded),
      label: '练习',
    ),
    NavigationDestination(
      icon: Icon(Icons.fact_check_outlined),
      selectedIcon: Icon(Icons.fact_check_rounded),
      label: '错题',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: '我的',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(
            index: controller.selectedTab,
            children: [
              HomeScreen(controller: controller),
              LearnScreen(controller: controller),
              PracticeScreen(controller: controller),
              MistakesScreen(controller: controller),
              ProfileScreen(controller: controller),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: controller.selectedTab,
            onDestinationSelected: controller.selectTab,
            destinations: destinations,
          ),
        );
      },
    );
  }
}
