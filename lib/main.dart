import 'package:flutter/material.dart';
import 'screens/workout_list_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GymApp());
}

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Workout',
      theme: AppTheme.lightTheme,
      home: const WorkoutListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
