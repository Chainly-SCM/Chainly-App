class PredictionResponse {
  final int product_id;
  final double predicted_change_percentage;
  final String prediction_date;

  PredictionResponse({
    required this.product_id,
    required this.predicted_change_percentage,
    required this.prediction_date,
  });

  factory PredictionResponse.fromJson(Map<String, dynamic> json) {
    return PredictionResponse(
      product_id: json['product_id'] as int,
      predicted_change_percentage: (json['predicted_change_percentage'] as num)
          .toDouble(),
      prediction_date: json['prediction_date'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': product_id,
      'predicted_change_percentage': predicted_change_percentage,
      'prediction_date': prediction_date,
    };
  }
}
