import 'package:flutter/material.dart';
import 'utils/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const FitTrackProApp());
}

class FitTrackProApp extends StatelessWidget {
  const FitTrackProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitTrack Pro',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
