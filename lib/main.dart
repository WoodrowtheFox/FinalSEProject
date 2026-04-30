import 'package:flutter/material.dart';
import 'views/home_screen.dart';

void main() {
  runApp(const JobApp());
}

class JobApp extends StatelessWidget {
  const JobApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      title: 'Job App',
      //definitions of light/default theme stuff
      theme: ThemeData(
        colorScheme: ColorScheme.light().copyWith(
          surface: Color(0xFFFFFDD0),
          primary: Color(0xFF125D0D),
          onPrimary: Colors.white,
        ),
      ),
      //definitions of dark theme stuff
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark().copyWith(
          surface: Color(0xFF1C1C1C),
          primary: Color(0xFF125D0D),
        ),
      ),
      themeMode: ThemeMode.light,
      home: const HomeScreen(),
      
    );
  }
}

