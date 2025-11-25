import 'package:chainly/Core/helpers/spcaing.dart';
import 'package:chainly/Core/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/Real_time/detector_screen.dart';
import 'package:chainly/main.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class RealTimeDashboard extends StatefulWidget {
  const RealTimeDashboard({Key? key}) : super(key: key);

  @override
  State<RealTimeDashboard> createState() => _RealTimeDashboardState();
}

class _RealTimeDashboardState extends State<RealTimeDashboard> {
  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      _navigateToDetector();
    }
  }

  void _navigateToDetector() {
    if (cameras.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('No cameras available')));
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DetectorScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BackScreenHeader(context, text: "Real-Time Object Detection"),
          
           verticalSpace(50),
            ElevatedButton.icon(
              onPressed: _navigateToDetector,
              icon: const Icon(Icons.videocam),
              label: const Text('Start Detection'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
