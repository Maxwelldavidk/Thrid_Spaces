import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

// Uses Geolocator to provide the devices location
class PositionProvider extends ChangeNotifier {
  double latitude = 0; // Horizontal position
  double longitude = 0; // Vertical position
  bool positionKnown = true;//false; // Updated to true when the devices location is known
  Timer? _positionTimer; // The timer which dictates when we update location

  // Initializes the PositionProvider with a timer to update location every second
  PositionProvider() {
    // Edit this line to change the interval at which the location updates
    // _positionTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
    //   _updatePosition(); 
    // });
  }

  // Updates the position, positionKnown, and notifies consumers of this provider
  Future<void> _updatePosition() async {
    try {
      final Position position = await _determinePosition();
      latitude = position.latitude;
      longitude = position.longitude;
      positionKnown = true;
    } catch (e) {
      positionKnown = false;
    }
    notifyListeners();
  }

  // Uses Geolocator to update position
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.');
    } 

    return await Geolocator.getCurrentPosition();
  }

  // Cancels the timer
  @override
  void dispose() {
    _positionTimer?.cancel();
    super.dispose();
  }
}