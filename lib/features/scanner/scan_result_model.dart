class ScanResultModel {
  final String foodName;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;
  final String aiInsight;
  final String imageBase64;

  ScanResultModel({
    required this.foodName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.aiInsight,
    required this.imageBase64,
  });

  factory ScanResultModel.fromJson(
      Map<String, dynamic> json, String imageBase64) {
    return ScanResultModel(
      foodName: json['foodName'] ?? 'Unknown',
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      protein: (json['protein'] as num?)?.toInt() ?? 0,
      carbs: (json['carbs'] as num?)?.toInt() ?? 0,
      fats: (json['fats'] as num?)?.toInt() ?? 0,
      aiInsight: json['aiInsight'] ?? '',
      imageBase64: imageBase64,
    );
  }

  Map<String, dynamic> toFirestoreMap() {
    return {
      'foodName': foodName,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
      'aiInsight': aiInsight,
      'imageBase64': imageBase64,
    };
  }
}
