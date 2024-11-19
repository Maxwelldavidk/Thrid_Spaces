import 'package:thirdspaces/models/space.dart';

// Maintains a list of the user's saved Space objects
class Spaces {
  List<Space> _spaces;

  Spaces({required List<Space> spaces}) : _spaces = spaces;

  void upsertSpace(Space space) {
    final int index = _spaces.indexWhere((s) => s.id == space.id);
    
    if (index == -1) {
      _spaces.add(space);
    } else{
      _spaces[index] = space;
    }
  }
}