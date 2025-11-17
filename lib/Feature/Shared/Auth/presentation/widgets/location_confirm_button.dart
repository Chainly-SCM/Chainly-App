import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationConfirmButton extends StatelessWidget {
  final LatLng? position;
  final VoidCallback onConfirm;

  const LocationConfirmButton({
    super.key,
    required this.position,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: CustomButton(
        text: "Confirm Location",
        onPressed:
            position != null
                ? onConfirm
                : () => showDialog(
                  context: context,
                  builder:
                      (_) => const AlertDialog(
                        title: Text("Location Not Selected"),
                        content: Text("Please pick a location first."),
                      ),
                ),
      ),
    );
  }
}
