import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import '../widgets/info_field.dart';

class OrderInfoSection extends StatelessWidget {
  final bool isEditMode;
  final bool isEditing;
  final TextEditingController idController;
  final TextEditingController publicCodeController;
  final String orderId;
  final VoidCallback toggleSection;

  const OrderInfoSection({
    super.key,
    required this.isEditMode,
    required this.isEditing,
    required this.idController,
    required this.publicCodeController,
    required this.orderId,
    required this.toggleSection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                AppImages.order,
                width: 24,
                height: 24,
                color: Colors.black54,
              ),
              const SizedBox(width: 8),
              const Text(
                'Order Information',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              const Spacer(),
              if (isEditMode)
                IconButton(
                  icon: Icon(isEditing ? Icons.check : Icons.edit),
                  onPressed: toggleSection,
                ),
            ],
          ),
          const SizedBox(height: 12),
          isEditing
              ? CustomTextFormField(
                  controller: idController,
                  labelText: 'Order ID',
                  fillcolor: Colors.white,
                )
              : InfoField(text: orderId),
          const SizedBox(height: 12),
          isEditing
              ? CustomTextFormField(
                  controller: publicCodeController,
                  labelText: 'Public Code',
                  fillcolor: Colors.white,
                )
              : InfoField(
                  text: publicCodeController.text.isNotEmpty
                      ? publicCodeController.text
                      : 'N/A',
                ),
        ],
      ),
    );
  }
}
