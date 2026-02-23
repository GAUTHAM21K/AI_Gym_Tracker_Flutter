import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/constants/exercises.dart';
import 'package:gymtracker/model/exercise_model.dart';

final exerciseSearchQueryProvider = StateProvider<String>((ref) => "");

final filteredExercisesProvider = Provider<List<Exercise>>((ref) {
  final allExercises = ref.watch(allExercisesProvider);
  final query = ref.watch(exerciseSearchQueryProvider).toLowerCase();

  if (query.isEmpty) return allExercises;

  return allExercises.where((ex) {
    return ex.name.toLowerCase().contains(query) ||
        ex.muscleGroup.toLowerCase().contains(query);
  }).toList();
});
final exercisesProvider = Provider<List<Exercise>>((ref) {
  final allExercises = ref.watch(allExercisesProvider);
  return allExercises.toList();
});

final chestExercisesProvider = Provider<List<Exercise>>((ref) {
  final chestExercises = ref.watch(chestExcerciseProvider);

  return chestExercises.toList();
});

final backExercisesProvider = Provider<List<Exercise>>((ref) {
  final backExercises = ref.watch(backExerciseProvider);

  return backExercises.toList();
});
final legsExercisesProvider = Provider<List<Exercise>>((ref) {
  final legsExercises = ref.watch(armExerciseProvider);

  return legsExercises.toList();
});
final armsExercisesProvider = Provider<List<Exercise>>((ref) {
  final armsExercises = ref.watch(armExerciseProvider);

  return armsExercises.toList();
});
final pullExercisesProvider = Provider<List<Exercise>>((ref) {
  final pullExercises = ref.watch(pullExerciseProvider);

  return pullExercises.toList();
});
final pushExercisesProvider = Provider<List<Exercise>>((ref) {
  final pushExercises = ref.watch(pushExerciseProvider);

  return pushExercises.toList();
});
