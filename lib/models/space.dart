import 'package:isar/isar.dart';

part 'space.g.dart';

// Represents a 'third space' entry with a unique id, location in latitude and longitude, name, and description
@collection
class Space {
  Id? id; // Unique identification number
  final double latitude; // Horizontal location
  final double longitude; // Vertical location
  final String name; // Name of the space, user populated
  final String description; // Description of the space, user populated

  // Simple constructor with all fields required and named
  Space({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.description
  });

  // Constructor to create a new Space with the given space's id and given newName and newDescription
  Space.updateSpace(Space space, String newName, String newDescription)
    : id = space.id,
      latitude = space.latitude,
      longitude = space.longitude,
      name = newName,
      description = newDescription;
}