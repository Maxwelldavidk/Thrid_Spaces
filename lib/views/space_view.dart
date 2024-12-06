import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/models/space.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';

// User interface when editing, viewing, or creating a new space
class SpaceView extends StatefulWidget {
  final Space space; // current entry

  const SpaceView({super.key, required this.space});

  @override
  State<SpaceView> createState() => _SpaceViewState();
}

// State for the space view
class _SpaceViewState extends State<SpaceView>{
  late TextEditingController descriptionController; // lets the description be updated in real time
  String currentText = '';
  String currentTitle = '';

  // two stacks past and future for description
  List<String> pastDesc = [];
  List<String> futureDesc = [];

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController(text: widget.space.description);
    pastDesc.add(widget.space.description);
    currentText = widget.space.description;
    currentTitle = widget.space.name;
  }

  @override
  // given context for widget placement, returns a widget with the top bar, input for space title and desc
  // and bottom nav bar with different actions
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 253, 253),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 49, 48, 73), 
        title: Text('Your Space', 
        style: GoogleFonts.inter(color: const Color.fromARGB(255, 216, 217, 227),
        fontWeight: FontWeight.bold,
        fontSize: 35,),
        ),
        leading: IconButton( // back without saving
          icon: const Icon(Icons.arrow_back, color: Colors.white, semanticLabel: 'Back to all spaces'),
          tooltip: 'Back (without saving)',
          onPressed: () {
            Navigator.pop(context, this); //_popBack(context);
          },
        ),
      ),
      body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          TextFormField(
            initialValue: currentTitle,
            decoration: InputDecoration(
              labelText: 'Place',
              labelStyle: const TextStyle(color: Color.fromARGB(255, 49, 48, 73)),
              filled: true,
              fillColor: Colors.black.withOpacity(0.1), // cool transparent back
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
              ),
              enabledBorder: OutlineInputBorder( // hovr
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
              ),
              focusedBorder: OutlineInputBorder( // brighter in focus
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
            style: GoogleFonts.inter(textStyle: const TextStyle(color: Colors.black),),
            onChanged: (value) {
              setState(() {
                currentTitle = value;
              });
            },
          ),
          const SizedBox(height: 16),
          TextFormField( // same settings for content field
            controller: descriptionController, //added
            maxLines: null,
            decoration: InputDecoration(
              labelText: 'Description',
              labelStyle: const TextStyle(color: Color.fromARGB(255, 49, 48, 73)),
              filled: true,
              fillColor: Colors.black.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.black.withOpacity(0.2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
            style: GoogleFonts.inter(textStyle: const TextStyle(color: Colors.black),),
            onChanged: (value) {
              // push value onto past actions
              setState(() {
                currentText = value;
              });
              futureDesc.clear();
              pastDesc.add(value);
            },
          ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
            onDestinationSelected: (int index) {
              // call undo and redo and save buttons
              if (index == 0) {
                _popBack(context);
              } else if (index == 1) {
                undo();
              } else if (index == 2) {
                redo();
              } else { 
                _deleteSpace(context);
              }
            },
            indicatorColor: Colors.grey,
            destinations: const <Widget>[
              NavigationDestination(icon: Icon(Icons.save), label: "Save"),
              NavigationDestination(icon: Icon(Icons.undo), label: "Undo"),
              NavigationDestination(icon: Icon(Icons.redo), label: "Redo"),
              NavigationDestination(icon: Icon(Icons.delete), label: "Delete"),
              // 3 buttons undo redo save
            ],
          ),
    );
  }

// undoes a singular typing change
  void undo() {
    if (pastDesc.isNotEmpty) {
      final lastValue = pastDesc.removeLast();
  
      if (pastDesc.isNotEmpty) { // if its not empty again then i can set it to the last thing
        futureDesc.add(lastValue); //lastValue
        setState(() {
          descriptionController.text = pastDesc.last;
        });
        currentText = pastDesc.last;
      } else {
        pastDesc.add(lastValue); // lastValue
      }
    }
  }

// redoes a single typing change
  void redo() {
    if (futureDesc.isNotEmpty) {
      final lastUndid = futureDesc.removeLast();
      pastDesc.add(lastUndid);
      setState(() {
        descriptionController.text = pastDesc.last;
      });
      currentText = pastDesc.last;
    }
  }

 // given context updates the space and returns it to the list of spaces
  void _popBack(BuildContext context){
    final updatedSpace = Space.updateSpace(widget.space, currentTitle, currentText); 

    Navigator.pop(context, updatedSpace);
  }

// given context, deletes the space from the list and goes back to the other view
  void _deleteSpace(BuildContext context) {
    final provider = Provider.of<SpacesProvider>(context, listen: false);
    provider.deleteSpace(widget.space); 
    Navigator.pop(context);  // same as back
  }

}
