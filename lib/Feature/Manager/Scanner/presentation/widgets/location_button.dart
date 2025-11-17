import 'package:chainly/Core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Manager/Scanner/presentation/screens/location_picker_screen.dart';
import 'package:flutter/material.dart';

class LocationButton extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final Function(double lat, double lng) onLocationPicked;

  const LocationButton({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.onLocationPicked,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      fontsize: 15,
      text: latitude != null && longitude != null
          ? 'Lat: $latitude, Lng: $longitude'
          : "Choose Location",

      imagePath: AppImages.location,
      onPressed: () async {
        final result = await Navigator.push<Map<String, double>?>(
          context,
          MaterialPageRoute(builder: (_) => const LocationPickerScreen()),
        );
        if (result != null) {
          onLocationPicked(result['lat']!, result['lng']!);
        }
      },
    );
  }
}
