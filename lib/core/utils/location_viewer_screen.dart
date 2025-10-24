import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationViewerScreen extends StatefulWidget {
  final double latitude;
  final double longitude;
  final String? title;

  const LocationViewerScreen({
    super.key,
    required this.latitude,
    required this.longitude,
    this.title,
  });

  @override
  State<LocationViewerScreen> createState() => _LocationViewerScreenState();
}

class _LocationViewerScreenState extends State<LocationViewerScreen> {
  GoogleMapController? _mapController;
  late LatLng position;

  @override
  void initState() {
    super.initState();
    position = LatLng(widget.latitude, widget.longitude);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BackScreenHeader(context, text: widget.title ?? 'Location Viewer'),
          GoogleMap(
            initialCameraPosition: CameraPosition(target: position, zoom: 16),
            onMapCreated: (c) => _mapController = c,
            markers: {
              Marker(markerId: const MarkerId('view'), position: position),
            },
          ),
        ],
      ),
    );
  }
}
