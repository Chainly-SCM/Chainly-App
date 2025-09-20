import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import '../widgets/info_field.dart';
import '../widgets/expandable_location.dart';

class EditableLocationWidget extends StatelessWidget {
  final String title;
  final String status;
  final bool isEditMode;
  final bool isEditing;
  final VoidCallback toggleSection;

  const EditableLocationWidget({
    super.key,
    required this.title,
    required this.status,
    required this.isEditMode,
    required this.isEditing,
    required this.toggleSection,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandableLocation(
      title: title,
      status: status,
      onEdit: isEditMode ? toggleSection : null,
      fields: [
        isEditing
            ? TextFormField(
                decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder()),
              )
            : const InfoField(text: '02.09.2025', image: AppImages.date),
        const SizedBox(height: 8),
        isEditing
            ? TextFormField(
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
              )
            : const InfoField(text: 'Adham Sherif', image: AppImages.face),
        const SizedBox(height: 8),
        isEditing
            ? TextFormField(
                decoration: const InputDecoration(labelText: 'Notes', border: OutlineInputBorder()),
              )
            : const InfoField(text: 'Notes', image: AppImages.notes),
      ],
      onOpenMap: () {},
    );
  }
}
