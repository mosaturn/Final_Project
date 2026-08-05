class HistoryLogModel {
  final String id;
  final String foodName;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;
  final String imageBase64;
  final DateTime loggedAt;

  HistoryLogModel({
    required this.id,
    required this.foodName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.imageBase64,
    required this.loggedAt,
  });

  factory HistoryLogModel.fromFirestore(String id, Map<String, dynamic> data) {
    return HistoryLogModel(
      id: id,
      foodName: data['foodName'] ?? 'Unknown',
      calories: (data['calories'] as num? ?? 0).toInt(),
      protein: (data['protein'] as num? ?? 0).toInt(),
      carbs: (data['carbs'] as num? ?? 0).toInt(),
      fats: (data['fats'] as num? ?? 0).toInt(),
      imageBase64: data['imageBase64'] ?? '',
      loggedAt: (data['loggedAt'] as dynamic)?.toDate() ?? DateTime.now(),
    );
  }
}
