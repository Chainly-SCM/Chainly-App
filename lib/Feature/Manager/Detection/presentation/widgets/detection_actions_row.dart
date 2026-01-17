import 'package:flutter/material.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/action_card.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/product_line_screen.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/real_time_dashboard_screen.dart';
import 'package:chainly/core/Theme/app_images.dart';

class DetectionActionsRow extends StatelessWidget {
  const DetectionActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ProductionLineScreen(isUploadMode: true),
                  ),
                );
              },
              child: actionCard(image: AppImages.upload, text: "Upload Video"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ProductionLineScreen(isUploadMode: false),
                  ),
                );
              },
              child: actionCard(image: AppImages.record, text: "Record Video"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RealTimeDashboard(),
                  ),
                );
              },
              child: actionCard(image: AppImages.upload, text: "Real-time "),
            ),
          ),
        ],
      ),
    );
  }
}
