/// Which limit of a counter is meant.
enum DhikrGoal { daily, overall }

/// Progress towards a goal that may be exceeded.
class GoalProgress {
  const GoalProgress({required this.count, required this.goal})
    : assert(goal > 0, 'A goal must be positive');

  final int count;
  final int goal;

  bool get isComplete => count >= goal;

  /// Repetitions beyond the goal.
  int get exceeded => isComplete ? count - goal : 0;

  int get remaining => isComplete ? 0 : goal - count;

  /// From 0 to 1; stays 1 when the goal is exceeded.
  double get fraction => isComplete ? 1 : count / goal;

  /// Rounded down, so that 100 always means complete.
  int get percent => isComplete ? 100 : count * 100 ~/ goal;

  @override
  bool operator ==(Object other) =>
      other is GoalProgress && other.count == count && other.goal == goal;

  @override
  int get hashCode => Object.hash(count, goal);
}
