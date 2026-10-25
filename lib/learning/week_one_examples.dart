/// Small helpers that use the Week 1 Dart concepts in meaningful app features.
class WeekOneExamples {
  const WeekOneExamples._();

  /// if / else if / else turns a topic count into a friendly level label.
  static String learningLevel(int completedTopics) {
    if (completedTopics >= 8) {
      return 'Project ready';
    } else if (completedTopics >= 4) {
      return 'Building momentum';
    } else {
      return 'Getting started';
    }
  }

  /// A while loop counts finished milestones one position at a time.
  static int countCompletedMilestones(List<bool> milestones) {
    int index = 0;
    int completed = 0;

    while (index < milestones.length) {
      if (milestones[index]) {
        completed = completed + 1;
      }
      index++;
    }
    return completed;
  }

  /// Arithmetic and comparison operators calculate a safe 0-to-1 ratio.
  static double completionRatio(List<bool> milestones) {
    if (milestones.isEmpty) {
      return 0.0;
    }
    final int completed = countCompletedMilestones(milestones);
    return completed / milestones.length;
  }

  /// A standard for loop creates a useful, readable summary.
  static String skillSummary(List<String> skills) {
    String summary = '';
    for (int index = 0; index < skills.length; index++) {
      summary +=
          index == skills.length - 1 ? skills[index] : '${skills[index]} • ';
    }
    return summary;
  }

  /// Logical operators combine two bool expressions.
  static bool canReceiveEmail({
    required bool isAvailable,
    required String email,
  }) {
    return isAvailable && email.isNotEmpty;
  }
}
