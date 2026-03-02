import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/utils/info_field.dart';
import '../widgets/expandable_location.dart';

class LocationWidget extends StatelessWidget {
  final String title;
  final String status;
  final String? date;
  final String? name;
  final String? notes;
  final Function()? onOpenMap;

  const LocationWidget({
    super.key,
    required this.title,
    required this.status,
    this.date,
    this.name,
    this.notes,
    this.onOpenMap,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandableLocation(
      title: title,
      status: status,
      onEdit: null,
      fields: [
        InfoField(text: date ?? 'Unknown date', image: AppImages.date),
        const SizedBox(height: 8),
        InfoField(text: name ?? 'Unknown name', image: AppImages.face),
        const SizedBox(height: 8),
        InfoField(text: notes ?? 'No notes', image: AppImages.notes),
      ],
      onOpenMap: onOpenMap,
    );
  }
}
