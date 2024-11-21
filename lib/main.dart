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
  int _currentTabIndex = 0;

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
        bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState((){
            _currentTabIndex = index;
          });
        },
        indicatorColor: Colors.grey,
        selectedIndex: _currentTabIndex,
        destinations: const<Widget>[
          NavigationDestination(icon: Icon(Icons.list), label: "List view"),
          NavigationDestination(icon: Icon(Icons.location_on), label: "Map view")
        ]
      ),
      body: Center(child: 
        switch(_currentTabIndex) {
          0 => ListView(),
          1 => const Placeholder(),
          _ => const Placeholder()
        }
      ),
        );
      }
    );
  }
}
