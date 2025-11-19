import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

/// Entry point of the Shopping App.
void main() => runApp(const ShoppingApp());

/// The main application widget.
class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  /// Builds the widget tree for the application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Handlelister',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
