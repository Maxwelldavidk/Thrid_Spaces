import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';


class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});
  
  @override
  State<LoadingScreen> createState() => _SpaceViewState();
}

class _SpaceViewState extends State<LoadingScreen>{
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