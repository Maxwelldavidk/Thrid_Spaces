# thirdspaces

Third places act as a core setting for informal public life, offering connection, community, and relaxation outside home or the workplace (Oldenburg, 1989). 

In our app, users are able to save locations on a map as 3rd spaces, jot down how they are feeling and view each of their enries across app instance. 

## How to build and run the project 
1. Run 
    `git clone https://gitlab.cs.washington.edu/annikalm/third-spaces`
    in your folder of choice
2. Run `flutter pub get` to install the packages. 
3. `flutter run` to build the app. It should prompt you for a number, run on either Windows or MacOS. (The app hasn't been tested on other devices like Android.)

## Layout and Project Structure
Models - lib/models
- space - defines the space model to be able to be upserted with spaces
- spaces - implements isar to be able to upsert spaces into the ISAR database. 

Providers - lib/providers
- position_provider - provides the users position information using geoLocator. 
- spaces_provider - uses isar to upsert and delete spaces. 

Views - lib/views
- list_view.dart (ListSpacesView) -> ListSpacesView, this takes in the provider for Spaces and the positionProvider and populates the app in a listview with all of the Space entries. 
- loading_screen.dart -> Place holder if user can't show their location. 
- map_view.dart -> Uses Geolocator StatefulWidget that Takes in the users location info, acquires permission, takes in spacesProvider to populate the markers on the map. 

Main.dart - handles ISAR for Spaces, providers like SpacesProvider and PositionProvider using Consumers and ChangeNotifierProviders. Also manages NavigationBar logic for switching between 

## Data Design and Data Flow 
We used ISAR and Providers to be able to populate our location information between different views such as main and list_view or map_views using ChangeNotifierProviders and Consumer<Provider>.

MapView landmark data structure using a Map<LatLng, Space>. 
- to allow users to see markers and be able to edit them for each Space in our spaces, we need a way for different markers to be mapped to positions on the map 
- Therefore we created a Map object where we initially loop through the spaces from SpaceProvider and then save each entry into the map as <LatLng, Space>. 
- Then when the user clicks on a marker, we are able to push the SpaceView onto Navigator to navigate. 


Below our the data structures and custom objects we created: 

Space Scheme ISAR to handle our data structure for Space objects, which have id, lat, long, name, desc, 

Spaces ISAR: We handle a list of the user’s Space objects using Spaces, allowing upsert and remove logic. For example, to upsert into our database, we call spacesProvider.upsertSpace, which finds the index in the database and makes a write request to isar to populate it in the right spot. 

Position Provider: We used a position provider to keep track of the user's location
Position Provider fields: latitude, longitude, position known, _positionTimer for updating the user's location. For example, we take in Provider.of<SpacesProvider> in list_view.dart, which allows us to access the spacesProvider and remove or upsert different entries. 

To support this logic, we have a ChangeNotifierProvider located in runApp in main.dart, which creates an instance of the Position and Space Providers using isar. 

Then in the body of our build method in main.dart, we make Consumer<PositionProvider> to be able to populate the providers to views within our app such as MapView or ListSpacesView. 



We used Geolocator_Apple as well to interface with iOS and macOS to get custom user position information as well. requiring user permission with info.plist keys. 



