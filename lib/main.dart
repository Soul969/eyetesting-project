import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/calibration_screen.dart';
import 'screens/chart_screen.dart';
import 'screens/result_screen.dart';
import 'screens/history_screen.dart';

void main() {
  runApp(SnellenVisionApp());
}

class SnellenVisionApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snellen Vision Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        '/profiles': (context) => ProfileScreen(profiles: [], onSelect: (_) {}), // TODO: Connect to DB
        '/calibration': (context) => CalibrationScreen(),
        '/chart': (context) => ChartScreen(),
        '/result': (context) => ResultScreen(snellenFraction: '20/20', diopter: 0.0), // Placeholder
        '/history': (context) => HistoryScreen(results: []), // TODO: Connect to DB
      },
    );
  }
}

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

