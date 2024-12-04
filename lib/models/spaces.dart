import 'package:isar/isar.dart';
import 'package:thirdspaces/models/space.dart';

// Maintains a list of the user's saved Space objects
class Spaces {
  final List<Space> _spaces;
  final Isar _isar;

  // Simple constructor which initializes spaces to the given list of spaces
  Spaces({required Isar isar}) :
    _spaces = isar.spaces.where().findAllSync(),
    _isar = isar;

  // Getter to expose the list of spaces
  List<Space> get spaces => _spaces;


  // Adds the given space to the list of spaces or replaces the existing entry with the same
  // id if the id exists in the list
  Future<void> upsertSpace(Space space) async {
    final int index = _spaces.indexWhere((s) => s.id == space.id);
    
    if (index == -1) {
      _spaces.add(space);
    } else{
      _spaces[index] = space;
    }

    await _isar.writeTxn(() async {
      await _isar.spaces.put(space);
    });
  }

  Future<void> deleteSpace(Space space) async {
    if(space.id != null){
      _spaces.remove(space);

      await _isar.writeTxn(() {
        return _isar.spaces.delete(space.id!);
      });
    }
  }
}