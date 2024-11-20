import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thirdspaces/models/space.dart';

class EntryView extends StatefulWidget {
  final Space space;

  const EntryView({super.key, required this.space});

  @override
  State<EntryView> createState() => _SpaceViewState();
}

class _SpaceViewState extends State<EntryView>{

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
        style: GoogleFonts.abhayaLibre(color: Color.fromARGB(255, 216, 217, 227),
        fontWeight: FontWeight.bold,
        fontSize: 35,),
        )
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            _popBack(context);
          }
        },
        child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            TextFormField(
              initialValue: currentTitle,
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1), // cool transparent back
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
                enabledBorder: OutlineInputBorder( // hovr
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
                focusedBorder: OutlineInputBorder( // brighter in focus
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
              style: const TextStyle(color: Colors.white),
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
                labelText: 'Dream',
                labelStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
              style: const TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {
                  currentText = value;
                });
              },
            ),
            ],
        ),
      ),
      ),
    );        
  }
   
  

  void _popBack(BuildContext context){
    final updatedSpace = Space.updateSpace(widget.space, currentTitle, currentText); // updating the location on the map

    Navigator.pop(context, updatedSpace);
  }


}
