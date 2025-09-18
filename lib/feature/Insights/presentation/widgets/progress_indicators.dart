// widgets/progress_indicators.dart
import 'package:chainly/feature/Insights/data/models/report_summary_model.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ProgressIndicators extends StatelessWidget {
  final ReportSummaryModel summary;

  const ProgressIndicators({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircularPercentIndicator(
          radius: 70,
          lineWidth: 20,
          percent: summary.successRate,
          progressColor: const Color(0xFF2C9984),
          backgroundColor: Colors.grey.shade200,
          circularStrokeCap: CircularStrokeCap.round,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${(summary.successRate * 100).toStringAsFixed(0)}%",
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
          percent: summary.defectRate,
          progressColor: const Color(0xFFE57373),
          backgroundColor: Colors.grey.shade200,
          circularStrokeCap: CircularStrokeCap.round,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${(summary.defectRate * 100).toStringAsFixed(0)}%",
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