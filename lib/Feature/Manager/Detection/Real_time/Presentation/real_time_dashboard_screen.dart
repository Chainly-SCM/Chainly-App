import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/defect_detection_screen.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/results_screen.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/test.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';

class RealTimeDashboard extends StatelessWidget {
  const RealTimeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'QC / SCM Pipeline',
                style: AppTextStyles.urbanist16SemiBold(),
              ),
              const SizedBox(height: 16),
              CustomButton(
                text: "Start Real-Time Detection",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DetectionPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              const Divider(),

              const SizedBox(height: 16),
              CustomButton(
                text: "View Detection Results",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ResultsScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
