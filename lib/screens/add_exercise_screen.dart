import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/constants/exercises.dart';
import 'package:gymtracker/provider/active_workout_provider.dart';
import 'package:gymtracker/provider/exercise_provider.dart';

class AddExerciseScreen extends ConsumerWidget {
  const AddExerciseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final chestExercise = ref.read(chestExercisesProvider);
    final backExercise = ref.read(backExerciseProvider);
    final armsExercise = ref.read(armExerciseProvider);
    final legsExercise = ref.read(legExerciseProvider);
    final pushExercise = ref.read(pushExerciseProvider);
    final pullExercise = ref.read(pullExerciseProvider);
    final activeWorkout = ref.read(activeWorkoutProvider.notifier);

    // Define predesigned routines
    final List<Map<String, dynamic>> routines = [
      {'name': 'Chest', 'icon': Icons.fitness_center},
      {'name': 'Back', 'icon': Icons.architecture},
      {'name': 'Legs', 'icon': Icons.downhill_skiing},
      {'name': 'Push', 'icon': Icons.bolt},
      {'name': 'Pull', 'icon': Icons.reorder},
      {'name': 'Arms', 'icon': Icons.handshake},
    ];

    void customSelection(String group) {
      switch (group) {
        case "chest":
          activeWorkout.addExcerciseSet(chestExercise);
          break;
        case "back":
          activeWorkout.addExcerciseSet(backExercise);
          break;
        case "legs":
          activeWorkout.addExcerciseSet(legsExercise);
          break;
        case "push":
          activeWorkout.addExcerciseSet(pushExercise);
          break;
        case "pull":
          activeWorkout.addExcerciseSet(pullExercise);
          break;
        case "arms":
          activeWorkout.addExcerciseSet(armsExercise);
          break;
        default:
      }
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: colorScheme.surface,
            scrolledUnderElevation: 0,
            title: Text("Quick Start", style: theme.textTheme.headlineLarge),
          ),
          // 1. Grid of Predesigned Routines
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.2,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final routine = routines[index];
                final group = routine['name'] ?? '';
                return GestureDetector(
                  onTap: () {
                    customSelection(group.toString().toLowerCase());
                    context.push('/liveworkout');
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: colorScheme.outline.withOpacity(0.1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(routine['icon'], color: colorScheme.primary),
                        const SizedBox(width: 12),
                        Text(routine['name'], style: theme.textTheme.bodyLarge),
                      ],
                    ),
                  ),
                );
              }, childCount: routines.length),
            ),
          ),
          // 2. Custom Workout Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Custom Workout", style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () => context.push('/liveworkout'),
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: colorScheme.primary.withOpacity(0.5),
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          size: 40,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 120.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.format_quote,
                    color: colorScheme.primary.withOpacity(0.4),
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "\"Don't stop until you're proud.\"",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
