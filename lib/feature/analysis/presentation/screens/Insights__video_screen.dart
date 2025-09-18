import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/feature/analysis/data/models/reports/report_mode.dart';
import 'package:chainly/feature/analysis/logic/cubit/report/report_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:video_player/video_player.dart';

class InsightsVideoScreen extends StatefulWidget {
  final int? reportId;

  const InsightsVideoScreen({super.key, this.reportId});

  @override
  State<InsightsVideoScreen> createState() => _InsightsVideoScreenState();
}

class _InsightsVideoScreenState extends State<InsightsVideoScreen> {
  int currentPage = 1;
  final int itemsPerPage = 3;

  // Show options to share the report
  void _showShareOptions(BuildContext context, Report report) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Share Report',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(
                  context,
                  'Email',
                  Icons.email,
                  Colors.red.shade300,
                  () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Sharing via Email...')),
                    );
                  },
                ),
                _buildShareOption(
                  context,
                  'PDF',
                  Icons.picture_as_pdf,
                  Colors.red.shade700,
                  () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exporting as PDF...')),
                    );
                  },
                ),
                _buildShareOption(
                  context,
                  'Excel',
                  Icons.table_chart,
                  Colors.green.shade700,
                  () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exporting as Excel...')),
                    );
                  },
                ),
                _buildShareOption(
                  context,
                  'More',
                  Icons.more_horiz,
                  Colors.blue.shade700,
                  () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('More sharing options...')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Build share option item
  Widget _buildShareOption(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // Show dialog to play or download video
  void _showVideoPlaybackDialog(BuildContext context, String videoUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Video Options'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.play_circle_outline,
                color: Colors.teal,
              ),
              title: const Text('Play Video'),
              onTap: () {
                Navigator.pop(context);
                // Here you would implement video playback functionality
                // For example, navigate to a video player screen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Playing video...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.download_outlined, color: Colors.blue),
              title: const Text('Download Video'),
              onTap: () {
                Navigator.pop(context);
                // Here you would implement video download functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Starting download...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  // Helper method to build defect type item
  Widget _buildDefectTypeItem(
    String title,
    String percentage,
    double fraction,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                percentage,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFE57373),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: fraction,
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE57373)),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  // Helper method to build recommendation item
  Widget _buildRecommendationItem(
    String title,
    String description,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.teal, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    if (widget.reportId != null) {
      Future.microtask(
        () => context.read<ReportsCubit>().getReportById(widget.reportId!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              if (state is GetReportByIdLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is GetReportByIdSuccess) {
                final report = state.report;
                final defectRate = report.defectRate;
                final successRate = 1 - defectRate;

                // Assume 100 products per report for visualization
                final totalProducts = 100;
                final defectedProducts = (defectRate * totalProducts).round();

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with back button, date, and share button
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_ios, size: 20),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Insights",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            report.date,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(width: 10),
                          IconButton(
                            onPressed: () {
                              _showShareOptions(context, report);
                            },
                            icon: const Icon(
                              Icons.share,
                              size: 20,
                              color: Colors.teal,
                            ),
                            tooltip: 'Share',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Circular progress indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircularPercentIndicator(
                            radius: 70,
                            lineWidth: 20,
                            percent: successRate,
                            progressColor: const Color(0xFF2C9984),
                            backgroundColor: Colors.grey.shade200,
                            circularStrokeCap: CircularStrokeCap.round,
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${(successRate * 100).toStringAsFixed(0)}%",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Flawless",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF2C9984),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 1, height: 70),
                          CircularPercentIndicator(
                            radius: 70,
                            lineWidth: 20,
                            percent: defectRate,
                            progressColor: const Color(0xFFE57373),
                            backgroundColor: Colors.grey.shade200,
                            circularStrokeCap: CircularStrokeCap.round,
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${(defectRate * 100).toStringAsFixed(0)}%",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Defected",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFE57373),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Defected products card
                      Card(
                        color: const Color(0xffF6F6F6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 12, 10, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Defected Products header
                              Row(
                                children: [
                                  Image.asset(
                                    AppImages.defected,
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    "Defected Products",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: const Color(
                                        0xFFE57373,
                                      ).withOpacity(0.2),
                                    ),
                                    child: Text(
                                      "$defectedProducts of $totalProducts defected",
                                      style: const TextStyle(
                                        color: Color(0xFFE57373),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),

                              // Production Line info
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppImages.factory,
                                      width: 24,
                                      height: 24,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      report.productionLine.lineName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Defective Sessions List
                              Column(
                                children: List.generate(
                                  5, // Number of mock defective products
                                  (index) => Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: const Color(0xffE6E6E6),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.tag,
                                            color: Colors.teal,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '#345567', // Session ID
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '04 Sep 2025 · 12:09', // Date and time
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Pagination Controls
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.chevron_left,
                                      size: 20,
                                    ),
                                  ),
                                  for (int i = 1; i <= 3; i++)
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: i == 1
                                            ? Colors.teal
                                            : Colors.transparent,
                                      ),
                                      child: Center(
                                        child: Text(
                                          '$i',
                                          style: TextStyle(
                                            color: i == 1
                                                ? Colors.white
                                                : Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  const Text('...'),
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.chevron_right,
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),
/////////////////////////////////////////
                    
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is ReportsError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading report details',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          if (widget.reportId != null) {
                            context.read<ReportsCubit>().getReportById(
                              widget.reportId!,
                            );
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        child: const Text("Try Again"),
                      ),
                    ],
                  ),
                );
              }

              // Default state - empty screen with loading
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
