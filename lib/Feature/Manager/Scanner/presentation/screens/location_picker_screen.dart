// package:chainly/feature/scanner/presentation/pages/location_picker_screen.dart
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({super.key});

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  GoogleMapController? _mapController;
  LatLng? currentPosition;
  String _address = '';

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showError('Location service disabled');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showError('Location permission denied');
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _showError('Permission denied forever');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(
        () => currentPosition = LatLng(position.latitude, position.longitude),
      );
      _getAddressFromLatLng(position.latitude, position.longitude);

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(currentPosition!, 16),
      );
    } catch (e) {
      _showError('Unable to get location');
    }
  }

  Future<void> _getAddressFromLatLng(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        setState(() {
          _address =
              '${placemarks.first.street ?? ''}, ${placemarks.first.locality ?? ''}, ${placemarks.first.country ?? ''}';
        });
      }
    } catch (_) {}
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Location'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick Location'),
        backgroundColor: AppColors.white,
      ),
      body: currentPosition == null
          ? centeredCupertinoLoader()
          : Stack(
              children: [
                GoogleMap(
                  onMapCreated: (c) => _mapController = c,
                  initialCameraPosition: CameraPosition(
                    target: currentPosition!,
                    zoom: 16,
                  ),
                  onTap: (pos) {
                    setState(() => currentPosition = pos);
                    _getAddressFromLatLng(pos.latitude, pos.longitude);
                    _mapController?.animateCamera(CameraUpdate.newLatLng(pos));
                  },
                  markers: {
                    Marker(
                      markerId: const MarkerId('selected'),
                      position: currentPosition!,
                    ),
                  },
                ),
                if (_address.isNotEmpty)
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Card(
                      color: AppColors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(_address),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: CustomButton(
                    text: 'Confirm Location',
                    onPressed: () {
                      Navigator.pop(context, {
                        'lat': currentPosition!.latitude,
                        'lng': currentPosition!.longitude,
                        'address': _address.isNotEmpty
                            ? _address
                            : 'Unknown Location',
                      });
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
