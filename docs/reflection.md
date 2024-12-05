### Identify which of the course topics you applied (e.g. secure data persistence) and describe how you applied them. In addition to the list of topics enumerated above, you must also describe how your app design reflects what you learned about the Properties of People.

The four course topics we implemented were Isar, an undo and redo functionality, accessing sensors, and implementing stateful & stateless widgets.

For Isar, we applied it to save the user’s spaces when closing and reopening the application. Specifically, if the user added or modified a space with the map or list view, their changes would still be there when they reopen the app. 

For undo and redo functionality, we applied them within the view of editing a space’s name or description. We have an undo and redo button in our navigation bar that allows the user to undo or redo their last character change. Redoing becomes unavailable when the user makes a new change, and once you save or go back to the list view, you can’t undo your past changes (it’s ‘finalized’).

For accessing sensors, we accessed the user’s location by using a similar implementation to the PositionProvider we worked with in our Food Finder app. In this way we could use the user’s current location when creating a new space. When viewing the space later, the user’s location in that instance would be saved to calculate the distance from the user’s current location, as well as seeing their current/saved locations on the map.

For stateful and stateless widgets, we implemented a stateless widget for our listview, where each time the list view was changed (ex with adding or deleting a space), the widget would refresh. On the other hand, we used stateful widgets for our space entry view where edits to content on the page with undo, redo, typing, or deleting, would change the state of the widget. We also used a stateful widget for our map view, to track and place a marker at the user’s location on the map.

For the app design, we aimed to group buttons together to make them easy to find (such as with undo, redo, save, and delete when modifying a space). We kept a consistent bottom bar with relevant buttons (this also applies the idea that buttons at the edge of a screen are easier to click on), and made buttons large and have good contrast. Also when clicking on map markers, the hitbox is larger than the actual marker, so it’s easier to click on even if you miss a little. Generally we kept our design minimal so the colors were mostly black and white, (color was only used for top bars), had good contrast and the text was large.

### Discuss how doing this project challenged and/or deepened your understanding of these topics.

By applying the topics we learned to our project, we got to think about how these topics can be used in other contexts in other ways. For example, while we briefly learned about accessing sensors in section, we were able to directly apply this when using gps sensors to get the user’s location and place it at the right longitude and latitude on a map. Additionally, when we were thinking about the design of our project and which widgets should be stateless or stateful, we got general experience in how to view and plan our project’s infrastructure broadly and how all the separate parts would work together - like a change in our space view affecting the list or map view. By spending a lot of time implementing and debugging these concepts in our project, we all got experience working with different topics that will be really applicable in any future topics we do.

### Describe what changed from your original concept to your final implementation? Why did you make those changes from your original design vision?

Our final implementation was pretty similar with several minor changes. For one, we were originally going to have the user be able to type a place’s name into an input form and thus get the location on the map autofilled, but that followed our original plan of using the Google Maps API for our map view and locations. This didn’t end up working out because the subscription was paid, and while we tried other API’s like Mapbox’s, we couldn’t get them running on our devices, so we ended up using Flutter Map, which has more basic functionality but did most of what we wanted to do. Unfortunately, Flutter Map didn’t have an easy way to access specific place names and correlate them to a location, so we ended up forgoing that and instead opting to have the location just be placed at the user’s current location, assuming they are at that space.

We also ended up changing and adding buttons for our navigation bars to have better accessibility for screen readers by being labeled with text, as well as adding buttons for better functionality like to delete a space or undo/redo.
	
### Describe two areas of future work for your app, including how you could increase the accessibility and usability of this app.

One area of future work could be to open the app up to being used by multiple users at once, where they could share their marked spaces with other users (such as with a shared map). This would increase the usability of the app and allow people to find spaces near them that they hadn’t found already. 

Another area of work is to add a feature where users can edit a location after it’s been set. Currently, we have it so that the marker places at their current location and is after that uneditable. However with this feature the user would be able to (as mentioned before as well) enter a location like you would in Google Maps to save a location, or alternatively just click a new place on the map. This would increase both useability and accessibility by adding different methods of adding a space (ex if someone has trouble typing, or their location data isn’t working, they’d still have a method of saving a space).

### Cite anything (website or other resource) or anyone that assisted you in creating your solution to this assignment. Remember to include all online resources such as Stack Overflow, blogs, students in this class, or TAs and instructors who helped you during OH.

Dave Guo (340 student for our audit)
https://pub.dev/packages/flutter_map for flutter map
https://docs.fleaflet.dev/ for flutter map
https://api.flutter.dev/flutter/widgets/BuildContext/mounted.html for debugging async functions
https://medium.com/flutter-community/useful-list-methods-in-dart-6e173cac803d list functions in dart
www.thegoodtrade.com/features/third-place-community-spaces/ for discussing need
esl.uchicago.edu/2023/11/01/third-places-what-are-they-and-why-are-they-important-to-american-culture/ for discussing need

### Finally: thinking about CSE 340 as a whole: What do you feel was the most valuable thing you learned in CSE 340 that will help you beyond this class, and why?

The most valuable thing we learned was designing an app with accessibility in mind. This is because those topics were something none of us had covered much in other courses, so learning about WCAG and things like semantic text and color contrast was interesting and will be applicable when we work on future projects outside this class that will be deployed to the public.

### If you could go back and give yourself 2-3 pieces of advice at the beginning of the class, what would you say and why? (Alternatively: what 2-3 pieces of advice would you give to future students who take CSE 340 and why?)

If we could go back and give ourselves some advice, we would say firstly to start projects early because some of them take quite a bit longer than expected, especially when it comes to debugging. We’d also advise to add things like semantic text while coding a widget rather than at the end, because doing it all at once makes it easier to miss something that might’ve been implemented a while ago.
