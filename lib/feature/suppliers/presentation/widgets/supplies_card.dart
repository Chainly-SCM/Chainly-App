import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/feature/suppliers/presentation/screens/supplies_info_supplier.dart';
import 'supply_item.dart';

class SuppliesCard extends StatelessWidget {
  const SuppliesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SuppliesInfo()),
        );
      },
      child: Card(
        color: const Color(0xffF6F6F6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(AppImages.supplies,
                      height: 20, width: 20, color: Colors.black38),
                  const SizedBox(width: 8),
                  const Text(
                    'Supplies & Carbon Footprint',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const SupplyItem(name: 'Organic cotton', carbon: '85 CO₂e'),
              const SupplyItem(name: 'Recycled polyester', carbon: '85 CO₂e'),
              const SupplyItem(name: 'Canvas rolls', carbon: '85 CO₂e'),
            ],
          ),
        ),
      ),
    );
  }
}
