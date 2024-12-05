import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';

import '../models/space.dart';
import '../views/space_view.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  LatLng? userLocation; //store user lat and longitude
  Map<LatLng, Space> landmarks = {}; // Map to link LatLng to Space objects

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
      landmarks = {
        for (var space in spaces) LatLng(space.latitude, space.longitude): space
      };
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

  @override
  Widget build(BuildContext context) {
    // Listen to spaces changes from the provider
    final spacesProvider = Provider.of<SpacesProvider>(context);
    _updateLandmarks(spacesProvider.spaces);

    return Scaffold(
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
                    ...landmarks.entries.map(
                      (entry) {
                        final LatLng position = entry.key;
                        final Space space = entry.value;

                        return Marker(
                          point: position,
                          child: GestureDetector(
                            onTap: () async {
                              // Navigate to SpaceView when tapped
                              final updatedSpace = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SpaceView(space: space),
                                ),
                              );
                              // If space was updated, save it to the provider
                              if (updatedSpace != null && updatedSpace is Space) {
                                spacesProvider.upsertSpace(updatedSpace);
                              }
                            },
                            child: Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 30,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () async {
          if (userLocation != null) {
            if (context.mounted) {
              final newSpace = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SpaceView(
                    space: Space(
                      latitude: userLocation!.latitude, 
                      longitude: userLocation!.longitude,
                      name: '',
                      description: '',
                    ),
                  ),
                ),
              );
              // If a new space was created, save it to the provider
              if (newSpace != null && newSpace is Space) {
                    spacesProvider.upsertSpace(newSpace);
              }
            }
          }
        },
        tooltip: 'Add a new space',
        shape: CircleBorder(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.add, color: Colors.white,),
      )
    );
  }
}
