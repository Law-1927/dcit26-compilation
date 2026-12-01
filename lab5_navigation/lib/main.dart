import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/about_screen.dart';

void main() => runApp(const NavigationApp());

class NavigationApp extends StatelessWidget {
  const NavigationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const HomeScreen(),
      routes: {'/about': (_) => const AboutScreen()},
    );
  }
}
