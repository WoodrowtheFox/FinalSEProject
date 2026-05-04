import 'package:finaleproject/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'views/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finaleproject/views/theme_state.dart';
import 'package:finaleproject/models/notification_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:alarm/alarm.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationModel.initialize();
  await Alarm.init();



  final uid = FirebaseAuth.instance.currentUser?.uid; // Get the current user's UID to check their notification preference
    bool notificationsEnabled = true;
    
    if (uid != null) {
        final doc = await FirebaseFirestore.instance
            .collection('profile')
            .doc(uid)
            .get();
        notificationsEnabled = doc.data()?['notifications'] ?? true;
    }
    
    await NotificationModel.initializeFCM(notificationsEnabled);

    if (notificationsEnabled) { // Start the repeating notification timer if notifications are enabled
      await NotificationModel.startRepeatingNotification();
    }

  runApp(const JobApp());
}


class JobApp extends StatelessWidget {
  const JobApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, _) {
        return  MaterialApp(
          title: 'Job App',
          //definitions of light/default theme stuff
          theme: ThemeData(
            colorScheme: ColorScheme.light().copyWith(
              surface: Color(0xFFFFFDD0),
              primary: Color(0xFF125D0D),
              secondary: Color(0xFFE6E4BB),
              onPrimary: Colors.white,
            ),
            timePickerTheme: TimePickerThemeData(
              dayPeriodColor: Color(0xFF125D0D).withValues(alpha: .75),
              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Color(0xFF125D0D);
                } else {
                  return Color(0xFFFFFDD0);
                }
              }),
              entryModeIconColor: Color(0xFF125D0D),
              backgroundColor: Color(0xFFFFFDD0),
              dialBackgroundColor: Color(0xFFE6E4BB)
            )
          ),
          //definitions of dark theme stuff
          darkTheme: ThemeData(
            colorScheme: ColorScheme.dark().copyWith(
              surface: Color(0xFF1C1C16),
              primary: Color(0xFF82C87A),
              secondary: Color(0xFF191913),
              onPrimary: Colors.black,
            ),
            timePickerTheme: TimePickerThemeData(
              dayPeriodColor: Color(0xFF82C87A).withValues(alpha: .75),
              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Color(0xFF82C87A);
                } else {
                  return Color(0xFF1C1C16);
                }
              }),
              entryModeIconColor: Color(0xFF82C87A),
              backgroundColor: Color(0xFF1C1C16),
              dialBackgroundColor: Color(0xFF191913)
            )
          ),
          themeMode: currentMode,
          home: const SplashScreen(),
          
        );
      }
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), 
      builder: (context, snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return const Scaffold(
            backgroundColor: Colors.purpleAccent,
            body: Center(
              child: Text(
                'Sleep Scrum Boys',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                ),
              ), 
            );
          }
        if (snapshot.hasData && snapshot.data != null) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
