import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:as3ifni/features/quizzes/data/mastery_levels.dart';
import 'package:as3ifni/features/quizzes/presentation/screens/quiz_results_screen.dart';

void main() {
  test('levelName gives the right level', () {
    expect(levelName(0.2), 'Beginner');
    expect(levelName(0.68), 'Safety Explorer');
    expect(levelName(0.7), 'Safety Pro');
    expect(levelName(0.95), 'Safety Hero');
  });

  test('nextLevelName gives the next level, or null at the top', () {
    expect(nextLevelName(0.2), 'Safety Explorer');
    expect(nextLevelName(0.95), null);
  });

  testWidgets('results screen shows the score and a message', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(MaterialApp(//putsscreen on the test's fake phone
      home: QuizResultsScreen(
        score: 4,
        total: 5,
        onRestart: () {},
        onBack: () {},
      ),
    ));

    expect(find.text('4/5'), findsOneWidget);
    expect(find.text('Great job!'), findsOneWidget);
  });
}