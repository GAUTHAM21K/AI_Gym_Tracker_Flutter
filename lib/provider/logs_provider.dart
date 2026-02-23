import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/set_entery_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:gymtracker/model/workout_log_model.dart';

final workoutLogsProvider =
    NotifierProvider<WorkoutLogsNotifier, List<WorkoutLog>>(
      WorkoutLogsNotifier.new,
    );

class WorkoutLogsNotifier extends Notifier<List<WorkoutLog>> {
  late Box<WorkoutLog> _box;

  @override
  List<WorkoutLog> build() {
    _box = Hive.box<WorkoutLog>('workouts');
    generateDummyData();
    return _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  /// Generates dummy data for testing purposes
  Future<void> generateDummyData() async {
    final now = DateTime.now();

    final List<WorkoutLog> dummyLogs = [
      // Use ID '1' for Barbell Bench Press
      WorkoutLog(
        id: 'dummy_1',
        exerciseId: '1',
        date: now.subtract(const Duration(days: 14)),
        sets: [
          SetEntry(weight: 40.0, reps: 10, timestamp: now),
          SetEntry(weight: 40.0, reps: 10, timestamp: now),
        ],
      ),
      WorkoutLog(
        id: 'dummy_2',
        exerciseId: '1',
        date: now.subtract(const Duration(days: 7)),
        sets: [SetEntry(weight: 45.0, reps: 10, timestamp: now)],
      ),

      WorkoutLog(
        id: 'dummy_3',
        exerciseId: '1',
        date: now.subtract(const Duration(days: 3)),
        sets: [SetEntry(weight: 30.0, reps: 10, timestamp: now)],
      ),

      // Use ID '28' for Back Squat
      WorkoutLog(
        id: 'dummy_4',
        exerciseId: '28',
        date: now.subtract(const Duration(days: 10)),
        sets: [SetEntry(weight: 60.0, reps: 12, timestamp: now)],
      ),
    ];

    for (var log in dummyLogs) {
      await _box.put(log.id, log);
    }

    state = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }
  // // Add a new workout log
  // Future<void> addLog(WorkoutLog log) async {
  //   await _box.put(log.id, log);
  //   state = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  // }

  // // Delete a log
  // Future<void> deleteLog(String id) async {
  //   await _box.delete(id);
  //   state = _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  // }
}
