import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';
import 'package:thirdspaces/providers/position_provider.dart'; // Import for current location
import 'package:thirdspaces/models/space.dart';
import 'package:thirdspaces/views/space_view.dart';

// User interface for viewing spaces as a list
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
                // get position for new space
                final positionProvider = Provider.of<PositionProvider>(context, listen: false);
                double currentLatitude = 0.0;
                double currentLongitude = 0.0;

                // try to get the current location
                if (positionProvider.positionKnown) {
                  currentLatitude = positionProvider.latitude;
                  currentLongitude = positionProvider.longitude;
                } else {
                  try {
                    // fetch the current location if not already known
                    final position = await Geolocator.getCurrentPosition();
                    currentLatitude = position.latitude;
                    currentLongitude = position.longitude;
                  } catch (e) {
                    if (context.mounted) { // add context.mounted
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Unable to fetch current location: $e')),
                      );
                    }
                    // errors
                  }
                }
                // Navigate to SpaceView for a new space
                // added check for context mounted bcs of buildcontext across async gaps
                if (context.mounted) {
                  final newSpace = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SpaceView(
                        space: Space(
                          id: DateTime.now().millisecondsSinceEpoch, // Unique ID
                          latitude: currentLatitude, // add long and lat
                          longitude: currentLongitude,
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
              },
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
