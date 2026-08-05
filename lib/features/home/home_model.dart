class HomeModel {
  final String userName;
  final int dailyGoal;
  final int caloriesConsumed;
  final int streakDays;
  final int waterConsumedMl;
  final int waterGoalMl;

  HomeModel({
    required this.userName,
    required this.dailyGoal,
    required this.caloriesConsumed,
    required this.streakDays,
    this.waterConsumedMl = 0,
    this.waterGoalMl = 2000,
  });

  double get progressPercent =>
      dailyGoal == 0 ? 0 : (caloriesConsumed / dailyGoal).clamp(0, 1);

  double get waterProgressPercent =>
      waterGoalMl == 0 ? 0 : (waterConsumedMl / waterGoalMl).clamp(0, 1);
}
