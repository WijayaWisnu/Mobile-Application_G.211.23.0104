import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meal_app/main_tabs.dart';

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color.fromARGB(255, 131, 57, 0),
    primary: const Color.fromARGB(255, 220, 38, 38),
    secondary: const Color.fromARGB(255, 245, 158, 11),
    surface: Colors.white,
    onSurface: Colors.black,
    background: const Color.fromARGB(255, 250, 250, 250),
  ),
  textTheme: TextTheme(
    headlineLarge: GoogleFonts.lato(fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: GoogleFonts.lato(fontSize: 24, fontWeight: FontWeight.bold),
    titleLarge: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold),
    bodyLarge: GoogleFonts.lato(fontSize: 16),
    bodyMedium: GoogleFonts.lato(fontSize: 14),
  ),
  // ... rest of the code
);
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal App',
      theme: theme,
      home: const MainTabsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
