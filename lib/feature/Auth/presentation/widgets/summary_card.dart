// lib/feature/Auth/widgets/summary_card.dart
import 'package:chainly/core/helpers/exports.dart';
import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final String fullName;
  final String email;
  final String companyName;
  final String role;
  final String address;

  const SummaryCard({
    super.key,
    required this.fullName,
    required this.email,
    required this.companyName,
    required this.role,
    required this.address,
  });

  Widget _buildRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.Subtitle),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: AppTextStyles.Title, // استخدمي ستايل مناسب عندك
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Summary', style: AppTextStyles.Title),
            const SizedBox(height: 12),
            _buildRow(Icons.person, 'Full name', fullName),
            _buildRow(Icons.email, 'Email', email),
            _buildRow(Icons.business, 'Company', companyName),
            _buildRow(Icons.work, 'Role', role),
            _buildRow(Icons.location_on, 'Address', address),
          ],
        ),
      ),
    );
  }
}
