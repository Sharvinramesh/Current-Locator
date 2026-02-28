import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController controller;
  final Location _location = Location();
  LatLng? _currentPosition;
  final Set<Marker> _marker = {};

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    var serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;
    }
    var permissonGranded = await _location.hasPermission();
    if (permissonGranded == PermissionStatus.denied) {
      permissonGranded = await _location.requestPermission();
      if (permissonGranded != PermissionStatus.granted) return;
    }
    var locationData = await _location.getLocation();

    setState(() {
      _currentPosition = LatLng(
        locationData.latitude!,
        locationData.longitude!,
      );
      // marker
      _marker.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: _currentPosition!,
          infoWindow: const InfoWindow(title: 'You are here'),
        ),
      );
      // marker ends
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Current Location")),
      body:
          _currentPosition == null
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: _currentPosition!,
                  zoom: 19,
                ),
                onMapCreated: (GoogleMapController controller) {
                  controller = controller;
                },
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                markers: _marker,
              ),
    );
  }
}
