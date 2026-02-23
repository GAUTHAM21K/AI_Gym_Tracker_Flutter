import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/exercise_model.dart';
import 'package:gymtracker/model/set_entery_model.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:gymtracker/repository/workout_repository.dart';
import 'package:hive_flutter/hive_flutter.dart';

final activeWorkoutProvider =
    StateNotifierProvider<ActiveWorkoutNotifier, List<WorkoutLog>>((ref) {
      final repo = ref.watch(workoutRepositoryProvider);
      return ActiveWorkoutNotifier(repo);
    });

class ActiveWorkoutNotifier extends StateNotifier<List<WorkoutLog>> {
  final Box<WorkoutLog> _activeBox = Hive.box<WorkoutLog>('active_session');
  // ignore: unused_field
  final WorkoutRepository _mainRepo;

  ActiveWorkoutNotifier(this._mainRepo) : super([]) {
    _loadSession();
  }
  void _loadSession() {
    // Check if the box is actually open and has values
    if (_activeBox.isOpen) {
      state = _activeBox.values.toList();
    } else {
      state = [];
    }
  }

  void addExercise(Exercise exercise, {WorkoutLog? previousLog}) {
    // Use the FIRST set of the last session as the starting point
    // (Standard practice to avoid jumping straight to the heaviest 'Highest' set)
    final double initialWeight =
        (previousLog != null && previousLog.sets.isNotEmpty)
        ? previousLog.sets.first.weight
        : 0.0;

    final int initialReps = (previousLog != null && previousLog.sets.isNotEmpty)
        ? previousLog.sets.first.reps
        : 0;

    final newLog = WorkoutLog(
      id: DateTime.now().toString(),
      exerciseId: exercise.id,
      sets: [
        SetEntry(
          weight: initialWeight,
          reps: initialReps,
          timestamp: DateTime.now(),
          isCompleted: false,
        ),
      ],
      date: DateTime.now(),
    );

    state = [...state, newLog];
    _activeBox.add(newLog);
  }

  void addExcerciseSet(List<Exercise> list) {
    for (var i in list) {
      final newLog = WorkoutLog(
        id: DateTime.now().toString(),
        exerciseId: i.id,
        sets: [
          SetEntry(weight: 0, reps: 0, timestamp: DateTime.now()),
        ], // Start with 1 empty set
        date: DateTime.now(),
      );
      state = [...state, newLog];
      _activeBox.add(newLog);
    }
  }

  void addSet(int logIndex) {
    // 1. Get the current log for the specific exercise
    final currentLog = state[logIndex];

    // 2. Create a new set entry (defaults to 0 or clones the last set's values)
    final newSet = SetEntry(weight: 0, reps: 0, timestamp: DateTime.now());

    // 3. Create a new WorkoutLog instance with the updated sets list
    final updatedLog = WorkoutLog(
      id: currentLog.id,
      exerciseId: currentLog.exerciseId,
      sets: [...currentLog.sets, newSet], // Append the new set
      date: currentLog.date,
      note: currentLog.note,
    );

    // 4. Update the state list and the Hive box
    state[logIndex] = updatedLog;
    state = [...state]; // Trigger Riverpod listeners
    if (_activeBox.length > logIndex) {
      _activeBox.putAt(logIndex, updatedLog);
    } else {
      // If for some reason the box is out of sync, add it instead
      _activeBox.add(updatedLog);
    }
  }

  void updateSet(int logIndex, int setIndex, double weight, int reps) {
    state[logIndex].sets[setIndex] = SetEntry(
      weight: weight,
      reps: reps,
      timestamp: DateTime.now(),
    );
    state = [...state];
    _activeBox.putAt(logIndex, state[logIndex]);
  }

  void removeSet(int logIndex, int setIndex) {
    final currentLog = state[logIndex];

    // Create a new list from existing sets to maintain immutability
    final updatedSets = List<SetEntry>.from(currentLog.sets);

    if (setIndex >= 0 && setIndex < updatedSets.length) {
      updatedSets.removeAt(setIndex);

      // If no sets are left, remove the entire exercise from the workout
      if (updatedSets.isEmpty) {
        removeExercise(logIndex);
      } else {
        // Create an updated log with the remaining sets
        final updatedLog = WorkoutLog(
          id: currentLog.id,
          exerciseId: currentLog.exerciseId,
          sets: updatedSets,
          date: currentLog.date,
          note: currentLog.note,
        );

        // Update state and Hive
        state[logIndex] = updatedLog;
        state = [...state]; // Trigger UI rebuild
        _activeBox.putAt(logIndex, updatedLog);
      }
    }
  }

  void removeExercise(int logIndex) {
    if (logIndex >= 0 && logIndex < state.length) {
      // Remove from state
      final newState = [...state];
      newState.removeAt(logIndex);
      state = newState;

      // Remove from Hive
      _activeBox.deleteAt(logIndex);
    }
  }

  Future<void> finishWorkout(WidgetRef ref) async {
    if (state.isEmpty) return;

    try {
      // 1. Get the history box
      final historyBox = Hive.box<WorkoutLog>('workouts');

      // 2. Clone and save each log entry
      for (var log in state) {
        // Creating a NEW instance of WorkoutLog here
        final historyEntry = WorkoutLog(
          id:
              DateTime.now().millisecondsSinceEpoch.toString() +
              log.exerciseId, // Ensure unique ID for history
          exerciseId: log.exerciseId,
          sets: List<SetEntry>.from(log.sets), // Clone the list of sets
          date: DateTime.now(), // Set the completion date
          note: log.note,
        );

        await historyBox.add(historyEntry);
      }

      // 3. Clear the active session
      await clearSession();
    } catch (e) {
      debugPrint("Error finishing workout: $e");
    }
  }

  void toggleSetComplete(int logIndex, int setIndex) {
    final currentLog = state[logIndex];
    final updatedSets = List<SetEntry>.from(currentLog.sets);

    final set = updatedSets[setIndex];
    updatedSets[setIndex] = SetEntry(
      weight: set.weight,
      reps: set.reps,
      timestamp: set.timestamp,
      isCompleted: !set.isCompleted, // Flip the status
    );

    final updatedLog = WorkoutLog(
      id: currentLog.id,
      exerciseId: currentLog.exerciseId,
      sets: updatedSets,
      date: currentLog.date,
      note: currentLog.note,
    );

    state[logIndex] = updatedLog;
    state = [...state];
    _activeBox.putAt(logIndex, updatedLog); // Persist to Hive
  }

  Future<void> clearSession() async {
    await _activeBox.clear();
    state = [];
  }
}
