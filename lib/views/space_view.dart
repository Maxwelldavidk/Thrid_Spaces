import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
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
  
             
  }
   
  

  void _popBack(BuildContext context){
    final updatedSpace = Space.updateSpace(widget.space, currentTitle, currentText); // updating the location on the map

    Navigator.pop(context, updatedSpace);
  }


}
