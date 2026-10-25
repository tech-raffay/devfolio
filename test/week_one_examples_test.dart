import 'package:devfolio/learning/week_one_examples.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WeekOneExamples', () {
    test('learningLevel covers all conditional branches', () {
      expect(WeekOneExamples.learningLevel(2), 'Getting started');
      expect(WeekOneExamples.learningLevel(5), 'Building momentum');
      expect(WeekOneExamples.learningLevel(8), 'Project ready');
    });

    test('while loop helper counts completed milestones', () {
      expect(
        WeekOneExamples.countCompletedMilestones(<bool>[true, false, true]),
        2,
      );
    });

    test('completionRatio handles data and an empty list', () {
      expect(WeekOneExamples.completionRatio(<bool>[true, false]), 0.5);
      expect(WeekOneExamples.completionRatio(<bool>[]), 0.0);
    });

    test('for loop helper formats a skill summary', () {
      expect(
        WeekOneExamples.skillSummary(<String>['Dart', 'Flutter']),
        'Dart • Flutter',
      );
    });
  });
}
