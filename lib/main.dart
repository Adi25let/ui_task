import 'package:flutter/material.dart';
import 'package:ui_task/calculator/calculator_screen.dart';
import 'package:ui_task/portfolio/home_screen.dart';
import 'notes/notes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Моё портфолио',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      );
  }
}