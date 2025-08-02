import 'package:flutter/material.dart';
import 'screens/session_selection_screen.dart';

void main() {
  runApp(const YogaSessionApp());
}

class YogaSessionApp extends StatelessWidget {
  const YogaSessionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modular Yoga Session',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SessionSelectionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}