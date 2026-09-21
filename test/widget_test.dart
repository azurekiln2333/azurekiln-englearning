import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:englearning/main.dart';
import 'package:englearning/models/learning_models.dart';
import 'package:englearning/state/learning_controller.dart';

void main() {
  testWidgets('opens the local CET learning dashboard', (tester) async {
    await tester.pumpWidget(const EnglishlyApp());

    expect(find.text('今日学习计划'), findsOneWidget);
    expect(find.text('继续词汇学习'), findsOneWidget);
    expect(find.text('本地模式'), findsOneWidget);
  });

  testWidgets('keeps navigation destinations available', (tester) async {
    await tester.pumpWidget(const EnglishlyApp());

    await tester.tap(find.byIcon(Icons.quiz_outlined));
    await tester.pumpAndSettle();
    expect(find.text('专项训练'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.fact_check_outlined));
    await tester.pumpAndSettle();
    expect(find.text('错题复盘'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pumpAndSettle();
    expect(find.text('我的学习'), findsOneWidget);
  });

  testWidgets('rates a word and advances the local session', (tester) async {
    await tester.pumpWidget(const EnglishlyApp());

    await tester.tap(find.byIcon(Icons.style_outlined));
    await tester.pumpAndSettle();
    expect(find.text('sustainable'), findsOneWidget);

    await tester.tap(find.text('已掌握'));
    await tester.pumpAndSettle();
    expect(find.text('enhance'), findsOneWidget);
  });

  test('switches level and submits local practice feedback', () {
    final controller = LearningController();
    addTearDown(controller.dispose);

    controller.setLevel(ExamLevel.cet6);
    expect(controller.currentWord.word, 'allocate');
    controller.selectAnswer(controller.currentQuestion.correctIndex);
    controller.submitAnswer();

    expect(controller.answerSubmitted, isTrue);
    expect(controller.practiceCorrect, 1);
  });
}
