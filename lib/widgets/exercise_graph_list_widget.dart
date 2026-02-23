import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:gymtracker/model/exercise_model.dart';
import 'package:gymtracker/provider/ai_provider.dart';
import 'package:gymtracker/widgets/ai_response.dart';
import 'package:gymtracker/widgets/exercise_graph_tile_widget.dart';

class ExpandableExerciseList extends StatelessWidget {
  final List<WorkoutLog> allLogs;
  final List<Exercise> availableExercises;
  final UserProfile user;

  const ExpandableExerciseList({
    required this.allLogs,
    required this.availableExercises,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, List<WorkoutLog>> groupedLogs = {};
    for (var log in allLogs) {
      groupedLogs.putIfAbsent(log.exerciseId, () => []).add(log);
    }

    final exercisesWithData = availableExercises
        .where(
          (ex) =>
              groupedLogs.containsKey(ex.id) && groupedLogs[ex.id]!.isNotEmpty,
        )
        .toList();

    const int threshold = 1;

    if (exercisesWithData.length < threshold) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              "No workouts recorded yet",
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            SizedBox(height: 8),
            Text(
              "Start a session to see your progress graphs here.",
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: exercisesWithData.length,
      itemBuilder: (context, index) {
        final exercise = exercisesWithData[index];
        final exerciseLogs = groupedLogs[exercise.id]!;

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ExpansionTile(
            title: Text(exercise.name),
            subtitle: Text(exercise.muscleGroup),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: ExerciseProgressGraph(logs: exerciseLogs),
                    ),
                    const Divider(height: 32),
                    // THE AI SECTION
                    Consumer(
                      builder: (context, ref, child) {
                        // Generate the prompt using the latest log
                        final latestLog = exerciseLogs.last;
                        // Note: You may need to pass the 'user' object here
                        // or fetch it via ref.watch(userProvider)
                        final setsInfo = latestLog.sets
                            .map((s) => '${s.weight}kg x ${s.reps}r')
                            .join(', ');
                        final prompt =
                            '''
                              User: ${user.experienceLevel}, Goal: ${user.fitnessGoal}.
                              Exercise: ${exercise.name}.
                              Performance: $setsInfo.
                            ''';

                        final aiAsync = ref.watch(aiFeedbackProvider(prompt));

                        return aiAsync.when(
                          data: (feedback) =>
                              FeedbackCard(aiResponse: feedback),
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                          error: (err, stack) =>
                              Text('Could not load coach advice: $err'),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
