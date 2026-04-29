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
        ),
      ),
      //definitions of dark theme stuff
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark().copyWith(
          primary: Color(0xFF125D0D),
        ),
      ),
      themeMode: ThemeMode.light,
      home: const HomeScreen(),
      
    );
  }
}

// TODO: make this once login/signup screens exist
//class SplashScreen extends StatelessWidget {
  //const SplashScreen({super.key});

//}