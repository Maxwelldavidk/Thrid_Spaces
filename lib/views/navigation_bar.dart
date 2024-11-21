import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final String currentView; 
  const NavBar({super.key, required this.currentView, required void Function(String view) onViewSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.list, semanticLabel: 'List view', color: currentView == 'list' ? Colors.black : Colors.grey),
          Icon(Icons.location_on, semanticLabel: 'Map view', color: currentView == 'map' ? Colors.black : Colors.grey)
        ]
      ),
    );
  }
}