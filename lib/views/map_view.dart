import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';

import '../models/space.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  LatLng? userLocation;
  List<LatLng> landmarks = [];

  @override
  void initState() {
    super.initState();
    _getUserLocation();
    _initializeLandmarks();
  }

  // Initialize landmarks by fetching spaces from the provider
  void _initializeLandmarks() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final spacesProvider = Provider.of<SpacesProvider>(context, listen: false);
      _updateLandmarks(spacesProvider.spaces);
    });
  }

  // Update landmarks whenever the spaces list changes
  void _updateLandmarks(List<Space> spaces) {
    setState(() {
      landmarks = spaces.map((space) => LatLng(space.latitude, space.longitude)).toList();
    });
  }

  // Returns a future with either the user's location or an error message
  Future<void> _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Location services are disabled.")),
        );
      }
      return;
    }

    // Check for location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Location permissions are denied.")),
          );
        }
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Location permissions are permanently denied.")),
        );
      }
      return;
    }

    // Get the current location
    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      userLocation = LatLng(position.latitude, position.longitude);
    });
  }

  // Add the user's current location as a landmark
  void _addLandmark() {
    if (userLocation != null) {
      setState(() {
        landmarks.add(userLocation!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen to spaces changes from the provider
    final spacesProvider = Provider.of<SpacesProvider>(context);
    _updateLandmarks(spacesProvider.spaces);

    return Scaffold(
      appBar: AppBar(
        title: Text("MapView"),
      ),
      body: userLocation == null
          ? Center(child: CircularProgressIndicator())
          : FlutterMap(
              options: MapOptions(
                initialCenter: userLocation ?? LatLng(0, 0),
                initialZoom: 15.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.app',
                ),
                MarkerLayer(
                  markers: [
                    // User's current location marker
                    Marker(
                      point: userLocation!,
                      child: Icon(
                        Icons.my_location,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),
                    // Landmarks markers
                    ...landmarks.map(
                      (landmark) => Marker(
                        point: landmark,
                        child: Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addLandmark,
        child: Icon(Icons.add),
      ),
    );
  }
}
