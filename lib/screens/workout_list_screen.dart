import 'package:flutter/material.dart';
import '../models/workout.dart';
import 'workout_detail_screen.dart';



final List<Workout> workouts = [
  Workout(
    name: 'Bench Press',
    description: 'Chest & triceps compound lift',
    sets: 4,
    reps: 8,
  ),
  Workout(
    name: 'Incline Dumbbell Press',
    description: 'Upper chest hypertrophy',
    sets: 3,
    reps: 10,
  ),
  Workout(
    name: 'Squats',
    description: 'Leg strength & core stability',
    sets: 5,
    reps: 5,
  ),
  Workout(
    name: 'Romanian Deadlift',
    description: 'Hamstrings & glutes',
    sets: 4,
    reps: 8,
  ),
  Workout(
    name: 'Pull Ups',
    description: 'Lats & upper back',
    sets: 4,
    reps: 8,
  ),
  Workout(
    name: 'Barbell Rows',
    description: 'Mid-back thickness',
    sets: 4,
    reps: 8,
  ),
  Workout(
    name: 'Overhead Press',
    description: 'Shoulders & core',
    sets: 4,
    reps: 6,
  ),
  Workout(
    name: 'Bicep Curls',
    description: 'Arm isolation',
    sets: 3,
    reps: 12,
  ),
  Workout(
    name: 'Tricep Dips',
    description: 'Triceps & chest',
    sets: 3,
    reps: 10,
  ),
];

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Routine'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          final workout = workouts[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              title: Text(
                workout.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(workout.description),
              trailing: const Icon(Icons.fitness_center),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        WorkoutDetailScreen(workout: workout),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
