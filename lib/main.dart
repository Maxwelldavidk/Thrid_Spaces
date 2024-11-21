import 'package:flutter/material.dart';
import 'package:thirdspaces/providers/position_provider.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/views/loading_screen.dart';
import 'package:thirdspaces/views/navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ThirdSpaces',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _currentView = 'list';

  void _switchView(String view) {
    setState(() {
      _currentView = view;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PositionProvider>(
      builder: (context, positionProvider, child) {
        // if there isnt an update yet, show loading screen.
        if (!positionProvider.positionKnown) {
          return const LoadingScreen();
        }
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('ThirdSpaces', semanticsLabel: 'ThirdSpaces',),
        ),
        body: _currentView == 'list' ? ListView() : const Placeholder(),
          bottomNavigationBar: NavBar(
            currentView: _currentView,
            onViewSelected: _switchView,
          ),
        );
      }
    );
  }
}
