import 'package:flutter/material.dart';

class LocationFab extends StatelessWidget {
  final VoidCallback onPressed;

  const LocationFab({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      right: 15,
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: Colors.white,
        child: const Icon(Icons.my_location, color: Colors.green),
      ),
    );
  }
}
