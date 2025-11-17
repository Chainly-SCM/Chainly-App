import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMap extends StatelessWidget {
  final Function(GoogleMapController) mapController;
  final LatLng currentPosition;
  final String address;
  final Function(LatLng) onTap;

  const LocationMap({
    super.key,
    required this.mapController,
    required this.currentPosition,
    required this.address,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      onMapCreated: (controller) => mapController(controller),
      initialCameraPosition: CameraPosition(target: currentPosition, zoom: 14),
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      markers: {
        Marker(
          markerId: const MarkerId("currentLocation"),
          position: currentPosition,
          infoWindow: InfoWindow(title: "Selected Location", snippet: address),
        ),
      },
      onTap: onTap,
    );
  }
}
