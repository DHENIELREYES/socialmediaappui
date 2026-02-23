import 'package:flutter/material.dart';
import 'auth_screen.dart'; // Import your login screen
import 'home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facelook',
      theme: ThemeData(
        brightness: Brightness.light,
        cardColor: Colors.white,
        primaryColor: const Color(0xFF1877F2),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        cardColor: const Color(0xFF1E1E1E),
        primaryColor: const Color(0xFF1877F2),
      ),
      themeMode: _themeMode,
      // --- THE CHANGE IS HERE ---
      home: AuthScreen(onThemeToggle: toggleTheme),
    );
  }
}