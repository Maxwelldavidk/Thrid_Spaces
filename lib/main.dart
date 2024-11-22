import 'package:flutter/material.dart';
import 'package:thirdspaces/providers/position_provider.dart';
import 'package:provider/provider.dart';
import 'package:thirdspaces/views/loading_screen.dart';
import 'package:thirdspaces/providers/spaces_provider.dart';
import 'package:thirdspaces/views/list_view.dart';
import 'package:thirdspaces/models/spaces.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PositionProvider()),
        ChangeNotifierProvider(
          create: (_) => SpacesProvider(spaces: Spaces(spaces: [])),
        ),
      ],
      child: const MyApp(),
    ),
  );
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

  // Titles for each tab
  final List<String> _titles = [
    'Saved Spaces', // Title for List View
    'Map View',     // Title for Map View
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<PositionProvider>(
      builder: (context, positionProvider, child) {
        if (!positionProvider.positionKnown) {
          return const LoadingScreen();
        }

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(
              _titles[_currentTabIndex], // Dynamic title
              semanticsLabel: _titles[_currentTabIndex],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          bottomNavigationBar: NavigationBar(
            onDestinationSelected: (int index) {
              setState(() {
                _currentTabIndex = index;
              });
            },
            indicatorColor: Colors.grey,
            selectedIndex: _currentTabIndex,
            destinations: const <Widget>[
              NavigationDestination(icon: Icon(Icons.list), label: "List view"),
              NavigationDestination(icon: Icon(Icons.location_on), label: "Map view"),
            ],
          ),
          body: Center(
            child: switch (_currentTabIndex) {
              0 => const ListSpacesView(),
              1 => const Placeholder(),
              _ => const Placeholder(),
            },
          ),
        );
      },
    );
  }
}
