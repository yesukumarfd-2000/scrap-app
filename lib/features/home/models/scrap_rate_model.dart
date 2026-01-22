class ScrapRateModel {
  final String type;
  final double ratePerUnit;
  final String unit;

  ScrapRateModel({
    required this.type,
    required this.ratePerUnit,
    required this.unit,
  });

  factory ScrapRateModel.fromJson(Map<String, dynamic> json) {
    return ScrapRateModel(
      type: json['type'],
      ratePerUnit: (json['ratePerUnit'] as num).toDouble(),
      unit: json['unit'],
    );
  }
}
