import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import '../widgets/outlined_image_button.dart';
import '../widgets/section_card.dart';

class NewSupplierScreen extends StatelessWidget {
  const NewSupplierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppHeader(title: 'Add New Supplier'),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: const [
                OutlinedImageButton(
                  imagePath: AppImages.Facility,
                  label: "Weaving & dyeing plant",
                ),
                OutlinedImageButton(
                  imagePath: AppImages.sector,
                  label: "Textiles",
                ),
              ],
            ),
            const SizedBox(height: 20),

            SectionCard(
              title: "Personal Information",
              icon: Icons.person_outline,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Name",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignUpLocationScreen(
                            role: "supplier",
                            email: "test@example.com",
                            fullName: "John Doe",
                            companyName: "My Company",
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.location_on, color: Colors.white),
                    label: const Text(
                      "Add Supplier’s Location",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            SectionCard(
              title: "Supplies & Carbon Footprint",
              icon: Icons.inventory_2_outlined,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => debugPrint("Add supply tapped"),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  "Add supply",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
