import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

// A loading screen for when the users location data isn't ready
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});
  
  @override
  State<LoadingScreen> createState() => _SpaceViewState();
}

// state for the loading screen
class _SpaceViewState extends State<LoadingScreen>{

  // given context for widget placement, returns a full-screen widget
  // for the loading screen animation
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 88, 138),
      body: Center(
      child: LoadingAnimationWidget.stretchedDots(
        color: Colors.white,
        size: 200,
      ),
    )
    );
  }
}