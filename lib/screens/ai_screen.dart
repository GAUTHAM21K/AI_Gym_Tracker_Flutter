import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/provider/exercise_provider.dart';
import 'package:gymtracker/provider/logs_provider.dart';
import 'package:gymtracker/provider/user_provider.dart';
import 'package:gymtracker/widgets/exercise_graph_list_widget.dart';

class AiScreen extends ConsumerWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final allLogs = ref.watch(workoutLogsProvider);
    final availableExercises = ref.watch(exercisesProvider);
    final user = ref.watch(userProvider).values.first;

    return Scaffold(
      appBar: AppBar(
        title: Text("AI Review", style: theme.textTheme.headlineMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => context.pop(),
        ),
      ),
      body: ExpandableExerciseList(
        allLogs: allLogs,
        availableExercises: availableExercises,
        user: user,
      ),
    );
  }
}
