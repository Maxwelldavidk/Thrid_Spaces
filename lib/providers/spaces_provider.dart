import 'package:flutter/material.dart';
import 'package:thirdspaces/models/space.dart';
import 'package:thirdspaces/models/spaces.dart';

// Provider to manage changes to user's saves Spaces
class SpacesProvider extends ChangeNotifier {
  final Spaces _spaces; // The list of Spaces managed by this provider

  // Simple constructor which initializes the provider with the given Spaces
  SpacesProvider({required Spaces spaces}) : _spaces = spaces;

  List<Space> get spaces => _spaces.spaces;

  // Proxies the call to upsert a space and notifies listeners
  void upsertSpace(Space space) {
    _spaces.upsertSpace(space);
    notifyListeners();
  }

  // Placeholder method for deleting a space
  void deleteSpace(Space space) {
    _spaces.deleteSpace(space);
    notifyListeners();
  }
}