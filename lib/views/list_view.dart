// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:thirdspaces/providers/spaces_provider.dart';
// import 'package:thirdspaces/models/space.dart';
// import 'package:thirdspaces/views/space_view.dart';

// class ListSpacesView extends StatelessWidget {
//   const ListSpacesView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Access the spaces list from the provider
//     final spacesProvider = Provider.of<SpacesProvider>(context);
//     final spaces = spacesProvider.spaces;

//     return Stack(
//       children: [
//         spaces.isEmpty
//             ? Center(
//                 child: Semantics(
//                   label: 'No saved spaces available',
//                   child: Text(
//                     'No spaces saved yet!',
//                     style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                           color: Colors.grey,
//                         ),
//                   ),
//                 ),
//               )
//             : ListView.builder(
//                 itemCount: spaces.length,
//                 itemBuilder: (context, index) {
//                   final Space space = spaces[index];
//                   return Semantics(
//                     label: 'Space: ${space.name}, ${space.description}',
//                     child: ListTile(
//                       key: ValueKey(space.id),
//                       title: Text(space.name),
//                       subtitle: Text(space.description),
//                       onTap: () async {
//                         // Navigate to SpaceView when tapped
//                         final updatedSpace = await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => SpaceView(space: space),
//                           ),
//                         );
//                         // If space was updated, save it to the provider
//                         if (updatedSpace != null && updatedSpace is Space) {
//                           spacesProvider.upsertSpace(updatedSpace);
//                         }
//                       },
//                     ),
//                   );
//                 },
//               ),
//         Positioned(
//           bottom: 16,
//           right: 16,
//           child: Semantics(
//             label: 'Add a new space',
//             child: FloatingActionButton(
//               onPressed: () async {
//                 // Navigate to SpaceView for a new space
//                 final newSpace = await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => SpaceView(
//                       space: Space(
//                         id: DateTime.now().millisecondsSinceEpoch, // Unique ID
//                         latitude: 0.0,
//                         longitude: 0.0,
//                         name: '',
//                         description: '',
//                       ),
//                     ),
//                   ),
//                 );
//                 // If a new space was created, save it to the provider
//                 if (newSpace != null && newSpace is Space) {
//                   spacesProvider.upsertSpace(newSpace);
//                 }
//               },
//               tooltip: 'Add New Space',
//               child: const Icon(Icons.add),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';
import 'package:thirdspaces/providers/position_provider.dart'; // Import for current location
import 'package:thirdspaces/models/space.dart';
import 'package:thirdspaces/views/space_view.dart';

class ListSpacesView extends StatelessWidget {
  const ListSpacesView({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the spaces and position providers
    final spacesProvider = Provider.of<SpacesProvider>(context);
    final positionProvider = Provider.of<PositionProvider>(context);
    final spaces = spacesProvider.spaces;

    return Stack(
      children: [
        spaces.isEmpty
            ? Center(
                child: Semantics(
                  label: 'No saved spaces available',
                  child: Text(
                    'No spaces saved yet!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                ),
              )
            : ListView.builder(
                itemCount: spaces.length,
                itemBuilder: (context, index) {
                  final Space space = spaces[index];
                  double? distance;

                  // Calculate distance if position is known
                  if (positionProvider.positionKnown) {
                    distance = Geolocator.distanceBetween(
                      positionProvider.latitude,
                      positionProvider.longitude,
                      space.latitude,
                      space.longitude,
                    );
                  }

                  return Semantics(
                    label: 'Space: ${space.name}, ${space.description}, ${distance != null ? 'Distance: ${(distance / 1000).toStringAsFixed(2)} km' : 'Distance unknown'}',
                    child: ListTile(
                      key: ValueKey(space.id),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(space.name, style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          if (distance != null)
                            Text(
                              '${(distance / 1000).toStringAsFixed(2)} km',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                        ],
                      ),
                      subtitle: Text(space.description),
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
                    ),
                  );
                },
              ),
        Positioned(
          bottom: 16,
          right: 16,
          child: Semantics(
            label: 'Add a new space',
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(16),
                backgroundColor: Theme.of(context).colorScheme.primary, // Use theme color
              ),
              onPressed: () async {
                // Navigate to SpaceView for a new space
                final newSpace = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SpaceView(
                      space: Space(
                        id: DateTime.now().millisecondsSinceEpoch, // Unique ID
                        latitude: 0.0,
                        longitude: 0.0,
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
              },
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
