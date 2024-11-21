import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/models/space.dart'; // Importing the Space model
import 'package:thirdspaces/providers/spaces_provider.dart'; // Importing the SpacesProvider for state management
import 'package:thirdspaces/views/space_view.dart'; // Importing the EntryView (or SpaceView) for detailed space editing

// A StatelessWidget that displays a scrollable list of saved spaces
class ListSpacesView extends StatelessWidget {
  const ListSpacesView({super.key}); // Constructor for the widget

  @override
  Widget build(BuildContext context) {
    // Access the SpacesProvider to retrieve the list of spaces
    final spacesProvider = Provider.of<SpacesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Spaces'), // Title for the app bar
        backgroundColor: const Color.fromARGB(255, 134, 131, 207), // Custom app bar color
      ),
      body: ListView.builder(
        // The number of items in the list corresponds to the number of saved spaces
        itemCount: spacesProvider.spaces.length,
        itemBuilder: (context, index) {
          // Retrieve the space at the current index
          final space = spacesProvider.spaces[index];
          return ListTile(
            title: Text(space.name), // Display the name of the space
            subtitle: Text(space.description), // Display the description of the space
            onTap: () async {
              // Navigate to the EntryView (space editor) when the list item is tapped
              final updatedSpace = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EntryView(space: space), // Pass the selected space to the EntryView
                ),
              );
              if (updatedSpace != null && updatedSpace is Space) {
                // If a valid updated space is returned, update it in the provider
                spacesProvider.upsertSpace(updatedSpace);
              }
            },
          );
        },
      ),
    );
  }
}
