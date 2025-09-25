import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const HolographApp());
}

class HolographApp extends StatelessWidget {
  const HolographApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Holograph',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: const Color(0xFF0A0E27),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00D4FF),
          secondary: Color(0xFF00B4D8),
          surface: Color(0xFF1A1F3A),
          background: Color(0xFF0A0E27),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

