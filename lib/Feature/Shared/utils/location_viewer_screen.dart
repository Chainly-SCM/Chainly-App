import 'package:chainly/core/Theme/app_colors.dart';
// import spacing helper removed (not used here)
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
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
      body: SafeArea(
        child: Column(
          children: [
            // Header row with back button and title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: BackScreenHeader(
                context,
                text: (widget.title != null && widget.title!.isNotEmpty)
                    ? (widget.title!.length > 20
                          ? '${widget.title!.substring(0, 20)}...'
                          : widget.title!)
                    : 'Location Viewer',
              ),
            ),

            // Fill the remaining space with the map so it renders correctly
            Expanded(
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: position,
                  zoom: 16,
                ),
                onMapCreated: (c) => _mapController = c,
                markers: {
                  Marker(markerId: const MarkerId('view'), position: position),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
