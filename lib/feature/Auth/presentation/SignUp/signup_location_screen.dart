part of 'package:chainly/feature/Auth/auth_imports.dart';

class SignUpLocationScreen extends StatefulWidget {
  final String role;
  final String email;
  final String fullName;
  final String companyName;

  const SignUpLocationScreen({
    super.key,
    required this.role,
    required this.email,
    required this.fullName,
    required this.companyName,
  });

  @override
  State<SignUpLocationScreen> createState() => _SignUpLocationScreenState();
}

class _SignUpLocationScreenState extends State<SignUpLocationScreen> {
  GoogleMapController? _mapController;
  LatLng? currentPosition;
  String _address = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showLocationServiceError();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showLocationPermissionError();
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _showLocationPermissionError();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      LatLng newPos = LatLng(position.latitude, position.longitude);

      setState(() => currentPosition = newPos);

      if (_mapController != null) {
        _mapController!.animateCamera(CameraUpdate.newLatLngZoom(newPos, 16));
      }

      _getAddressFromLatLng(position.latitude, position.longitude);
    } catch (e) {
      debugPrint("Error: $e");
      _showLocationError();
    }
  }

  Future<void> _getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        setState(() {
          _address =
              "${placemarks.first.street ?? ''}, ${placemarks.first.locality ?? ''}, ${placemarks.first.country ?? ''}";
          _searchController.text = _address;
        });
      }
    } catch (e) {
      debugPrint("Geocoding Error: $e");
    }
  }

  void _showLocationServiceError() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Location Service Disabled"),
            content: const Text(
              "Please enable location services to use this feature.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
    );
  }

  void _showLocationPermissionError() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Location Permission Required"),
            content: const Text(
              "This app needs location permission to function properly.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
    );
  }

  void _showLocationError() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Location Error"),
            content: const Text(
              "Unable to get your current location. Please try again.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
    );
  }

  void _onConfirmLocation() {
    if (currentPosition != null) {
      Navigator.pushNamed(
        context,
        Routes.signUpPassword,
        arguments: {
          'role':widget.role,
          'email': widget.email,
          'fullName': widget.fullName,
          'companyName': widget.companyName,
          'locationLatitude': currentPosition!.latitude,
          'locationLongitude': currentPosition!.longitude,
        },
      );
    } else {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text("Location Not Available"),
              content: const Text(
                "Please wait for location to load or try again.",
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Location",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Material(
        // Add Material widget here
        child:
            currentPosition == null
                ? const Center(child: CircularProgressIndicator())
                : Stack(
                  children: [
                    GoogleMap(
                      onMapCreated: (controller) {
                        _mapController = controller;
                        if (currentPosition != null) {
                          _mapController!.animateCamera(
                            CameraUpdate.newLatLngZoom(currentPosition!, 16),
                          );
                        }
                      },
                      initialCameraPosition: CameraPosition(
                        target:
                            currentPosition ?? const LatLng(30.0444, 31.2357),
                        zoom: 14,
                      ),
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                      markers:
                          currentPosition != null
                              ? {
                                Marker(
                                  markerId: const MarkerId("currentLocation"),
                                  position: currentPosition!,
                                  infoWindow: InfoWindow(
                                    title: "Selected Location",
                                    snippet: _address,
                                  ),
                                ),
                              }
                              : {},
                      onTap: (LatLng position) {
                        setState(() {
                          currentPosition = position;
                        });
                        _getAddressFromLatLng(
                          position.latitude,
                          position.longitude,
                        );
                      },
                    ),

                    // Search Bar
                    Positioned(
                      top: 16,
                      left: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: "Search for location...",
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                // Implement search functionality here
                              },
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Address Card
                    if (_address.isNotEmpty)
                      Positioned(
                        top: 80,
                        left: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            _address,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),

                    // Locate Me Button
                    Positioned(
                      bottom: 100,
                      right: 15,
                      child: FloatingActionButton(
                        onPressed: _getCurrentLocation,
                        backgroundColor: Colors.white,
                        child: const Icon(
                          Icons.my_location,
                          color: Colors.green,
                        ),
                      ),
                    ),

                    // Confirm Button
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: CustomButton(
                        text: "Confirm Location",
                        onPressed: _onConfirmLocation,
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}
