import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import '../widgets/info_field.dart';
import '../widgets/expandable_location.dart';

class EditableLocationWidget extends StatelessWidget {
  final String title;
  final String status;
  final String? date;
  final String? name;
  final String? notes;
  final Function()? onOpenMap;
  final bool isEditMode;
  final bool isEditing;
  final VoidCallback toggleSection;

  const EditableLocationWidget({
    super.key,
    required this.title,
    required this.status,
    this.date,
    this.name,
    this.notes,
    this.onOpenMap,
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
            ? CustomTextFormField(labelText: 'Date')
            : InfoField(text: date ?? 'Unknown date', image: AppImages.date),
        const SizedBox(height: 8),
        isEditing
            ? CustomTextFormField(labelText: 'Name')
            : InfoField(text: name ?? 'Unknown name', image: AppImages.face),
        const SizedBox(height: 8),
        isEditing
            ? CustomTextFormField(labelText: 'Notes')
            : InfoField(text: notes ?? 'No notes', image: AppImages.notes),
      ],
      onOpenMap: onOpenMap,
    );
  }
}
