import 'package:chainly/feature/home/presentation/screens/customdrawer.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/feature/home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/feature/home/presentation/widgets/home_header.dart';
import 'package:chainly/feature/home/presentation/widgets/insights_section.dart';
import 'package:chainly/feature/home/presentation/widgets/demand_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const CustomEndDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              const HomeHeader(),

              const SizedBox(height: 24),

              /// Welcome Text
              const Text("Welcome Nourhan", style: AppTextStyles.welcomeHome),
              const Text(
                "Ready to manage smarter?",
                style: AppTextStyles.welcomeHome,
              ),
              const SizedBox(height: 24),

              /// Insights
              const Text(
                "Today's Insights",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              const InsightsSection(),
              const SizedBox(height: 24),

              /// Rising Demands
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Rising Demands",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RisingDemandsScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "see all",
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              /// Demand Items
              const DemandItem(
                title: "Traveller Backpack",
                stock: "In-Stock: 60",
                message: "The demand is expected to increase by 15% tomorrow",
              ),
              const DemandItem(
                title: "Traveller Backpack",
                stock: "In-Stock: 60",
                message: "The demand is expected to increase by 15% tomorrow",
              ),
              const DemandItem(
                title: "Traveller Backpack",
                stock: "In-Stock: 60",
                message: "The demand is expected to increase by 15% tomorrow",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
