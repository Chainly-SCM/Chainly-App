// widgets/progress_indicators.dart
import 'package:chainly/feature/Insights/data/models/report_summary_model.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ProgressIndicators extends StatelessWidget {
  final ReportSummaryModel summary;

  const ProgressIndicators({super.key, required this.summary});

  /// Helper method to safely calculate percentage and avoid errors
  double _safePercentage(double value) {
    if (value.isNaN || value.isInfinite) {
      return 0.0;
    }
    return value.clamp(0.0, 1.0);
  }

  /// Helper method to safely format percentage display
  String _formatPercentage(double value) {
    final safeValue = _safePercentage(value);
    return "${(safeValue * 100).round()}%";
  }

  @override
  Widget build(BuildContext context) {
    final safeSuccessRate = _safePercentage(summary.successRate);
    final safeDefectRate = _safePercentage(summary.defectRate);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircularPercentIndicator(
          radius: 70,
          lineWidth: 20,
          percent: safeSuccessRate,
          progressColor: const Color(0xFF2C9984),
          backgroundColor: Colors.grey.shade200,
          circularStrokeCap: CircularStrokeCap.round,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _formatPercentage(summary.successRate),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Flawless",
                style: TextStyle(fontSize: 12, color: Color(0xFF2C9984)),
              ),
            ],
          ),
        ),
        CircularPercentIndicator(
          radius: 70,
          lineWidth: 20,
          percent: safeDefectRate,
          progressColor: const Color(0xFFE57373),
          backgroundColor: Colors.grey.shade200,
          circularStrokeCap: CircularStrokeCap.round,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _formatPercentage(summary.defectRate),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Defected",
                style: TextStyle(fontSize: 12, color: Color(0xFFE57373)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
