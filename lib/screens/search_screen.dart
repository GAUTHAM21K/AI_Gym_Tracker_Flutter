import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/model/exercise_model.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:gymtracker/provider/active_workout_provider.dart';
import 'package:gymtracker/provider/exercise_provider.dart';
import 'package:gymtracker/provider/logs_provider.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exerciseList = ref.watch(filteredExercisesProvider);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            context.pop();
          },
        ),
        title: Text('Search', style: theme.textTheme.headlineLarge),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          MySearchBar(),
          Expanded(
            child: ListView.builder(
              itemCount: exerciseList.length,
              itemBuilder: (context, index) {
                return _ExerciseCard(exercise: exerciseList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseCard extends ConsumerWidget {
  final Exercise exercise;

  _ExerciseCard({required this.exercise});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeWorkoutList = ref.read(activeWorkoutProvider.notifier);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            "https://static.vecteezy.com/system/resources/previews/031/691/831/large_2x/within-gym-with-modern-fitness-equipment-for-fitness-events-and-more-modern-of-gym-interior-with-equipment-sports-equipment-in-the-gym-created-with-generative-ai-photo.jpg",
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.fitness_center),
          ),
        ),
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(exercise.muscleGroup),
        trailing: const Icon(Icons.add_circle_outline),
        onTap: () {
          final history = ref.read(workoutLogsProvider);

          // Find the most recent entry for this exercise ID
          final lastSession = history.firstWhere(
            (log) => log.exerciseId == exercise.id,
            orElse: () => WorkoutLog(
              id: '',
              exerciseId: '',
              sets: [],
              date: DateTime.now(),
            ),
          );

          activeWorkoutList.addExercise(
            exercise,
            previousLog: lastSession.id.isEmpty ? null : lastSession,
          );
          context.pop();
        },
      ),
    );
  }
}

class MySearchBar extends ConsumerWidget {
  const MySearchBar({super.key});
  @override
  Widget build(context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Search exercises...",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: (value) =>
            ref.read(exerciseSearchQueryProvider.notifier).state = value,
      ),
    );
  }
}
