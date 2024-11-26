import 'package:thirdspaces/models/space.dart';

// Maintains a list of the user's saved Space objects
class Spaces {
  final List<Space> _spaces;

  // Simple constructor which initializes spaces to the given list of spaces
  Spaces({required List<Space> spaces}) : _spaces = spaces;

    // Getter to expose the list of spaces
  List<Space> get spaces => _spaces;


  // Adds the given space to the list of spaces or replaces the existing entry with the same
  // id if the id exists in the list
  void upsertSpace(Space space) {
    final int index = _spaces.indexWhere((s) => s.id == space.id);
    
    if (index == -1) {
      _spaces.add(space);
    } else{
      _spaces[index] = space;
    }
  }

  void deleteSpace(Space space) {
    _spaces.remove(space);
  }
}