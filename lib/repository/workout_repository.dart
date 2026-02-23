import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class WorkoutRepository {
  final Box<WorkoutLog> _workoutBox = Hive.box<WorkoutLog>('workouts');

  // Add  workout
  Future<void> saveWorkout(WorkoutLog log) async {
    await _workoutBox.add(log);
  }

  // Fetch previous workout
  WorkoutLog? getLastWorkoutForExercise(String exerciseId) {
    final logs = _workoutBox.values
        .where((log) => log.exerciseId == exerciseId)
        .toList();
    if (logs.isEmpty) return null;

    logs.sort((a, b) => b.date.compareTo(a.date));
    return logs.first;
  }

  // Get all
  List<WorkoutLog> getAllLogs() => _workoutBox.values.toList();
}

final workoutRepositoryProvider = Provider((ref) => WorkoutRepository());
