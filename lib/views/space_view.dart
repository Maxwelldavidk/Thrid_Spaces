import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thirdspaces/models/space.dart';

class SpaceView extends StatefulWidget {
  final Space space;

  const SpaceView({super.key, required this.space});

  @override
  State<SpaceView> createState() => _SpaceViewState();
}

class _SpaceViewState extends State<SpaceView>{

  String currentText = '';
  String currentTitle = '';

  @override
  void initState() {
    super.initState();
    currentText = widget.space.description;
    currentTitle = widget.space.name;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 253, 253),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 49, 48, 73), 
        title: Text('Welcome to Your Space', 
        style: GoogleFonts.inter(color: const Color.fromARGB(255, 216, 217, 227),
        fontWeight: FontWeight.bold,
        fontSize: 35,),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, semanticLabel: 'Back to all spaces'),
          onPressed: () {
            _popBack(context);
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
            initialValue: currentText,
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
              setState(() {
                currentText = value;
              });
            },
          ),
          ],
        ),
      ),
    );
  }


  void _popBack(BuildContext context){
    final updatedSpace = Space.updateSpace(widget.space, currentTitle, currentText); // updating the location on the map

    Navigator.pop(context, updatedSpace);
  }


}
