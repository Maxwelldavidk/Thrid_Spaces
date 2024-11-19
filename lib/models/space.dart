// Represents a 'third space' entry with a unique id, location in latitude and longitude, name, and description
class Space {
  final int id; // Unique identification number
  final double latitude; // Horizontal location
  final double longitude; // Vertical location
  final String name; // Name of the space, user populated
  final String description; // Description of the space, user populated

  // Simple constructor with all fields required and named
  Space({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.description
  });

  // Constructor to create a new Space with the given space's id and given newName
  Space.updateName(Space space, String newName)
    : id = space.id,
      latitude = space.latitude,
      longitude = space.longitude,
      name = newName,
      description = space.description;

  // Constructor to create a new Space with the given space's id and given newDescription
  Space.updateDescription(Space space, String newDescription)
    : id = space.id,
      latitude = space.latitude,
      longitude = space.longitude,
      name = newDescription,
      description = space.description;
}