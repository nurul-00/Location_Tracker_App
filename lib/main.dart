import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(const RealTimeLocationApp());
}

/// Root Application
class RealTimeLocationApp extends StatelessWidget {
  const RealTimeLocationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LocationTrackerScreen(),
    );
  }
}

/// Location Tracker Screen
class LocationTrackerScreen extends StatefulWidget {
  const LocationTrackerScreen({super.key});

  @override
  State<LocationTrackerScreen> createState() => _LocationTrackerScreenState();
}

class _LocationTrackerScreenState extends State<LocationTrackerScreen> {
  GoogleMapController? _mapController;
  Marker? _currentLocationMarker;
  final List<LatLng> _routePoints = [];
  Timer? _locationTimer;

  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(23.777176, 90.399452), // Default: Dhaka
    zoom: 14,
  );

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
    _startLiveLocationTracking();
  }

  Future<void> _requestLocationPermission() async {
    await Geolocator.requestPermission();
  }

  void _startLiveLocationTracking() {
    _locationTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _updateCurrentLocation(),
    );
  }

  Future<void> _updateCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final LatLng currentLatLng =
        LatLng(position.latitude, position.longitude);

    setState(() {
      _routePoints.add(currentLatLng);

      _currentLocationMarker = Marker(
        markerId: const MarkerId('current_location'),
        position: currentLatLng,
        infoWindow: InfoWindow(
          title: 'My Current Location',
          snippet:
              'Latitude: ${position.latitude}, Longitude: ${position.longitude}',
        ),
      );
    });

    _mapController?.animateCamera(
      CameraUpdate.newLatLng(currentLatLng),
    );
  }

  @override
  void dispose() {
    _locationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-Time Location Tracker'),
        backgroundColor: Colors.blue,
      ),
      body: GoogleMap(
        initialCameraPosition: _initialCameraPosition,
        myLocationEnabled: true,
        onMapCreated: (controller) => _mapController = controller,
        markers:
            _currentLocationMarker != null ? {_currentLocationMarker!} : {},
        polylines: {
          Polyline(
            polylineId: const PolylineId('live_route'),
            points: _routePoints,
            width: 5,
            color: Colors.blue,
          ),
        },
      ),
    );
  }
}
