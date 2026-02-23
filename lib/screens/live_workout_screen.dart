import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/provider/active_workout_provider.dart';
import 'package:gymtracker/provider/activity_data_provider.dart';
import 'package:gymtracker/widgets/sticky_timer_widget.dart';
import 'package:gymtracker/widgets/workout_log_card_widget.dart';

class LiveWorkoutScreen extends ConsumerStatefulWidget {
  const LiveWorkoutScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LiveWorkoutScreen();
}

class _LiveWorkoutScreen extends ConsumerState<LiveWorkoutScreen> {
  late Timer timer;
  int seconds = 0;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        seconds++;
      });
    });
  }

  String _formatTime(int totalSeconds) {
    int h = totalSeconds ~/ 3600;
    int m = (totalSeconds % 3600) ~/ 60;
    int s = totalSeconds % 60;
    return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    timer.cancel(); // Critical to prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeWorkout = ref.watch(activeWorkoutProvider);
    final date = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            showDialog(
              context: context,
              builder: (builder) => _DialogueBox(
                onConfirm: () {
                  ref.read(activeWorkoutProvider.notifier).clearSession();
                  context.pop();
                },
              ),
            );
          },
        ),
        title: Text('Live Workout', style: theme.textTheme.headlineLarge),
        actions: [
          TextButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (builder) => _DialogueBox(
                  onConfirm: () {
                    ref.read(activeWorkoutProvider.notifier).finishWorkout(ref);
                    ref
                        .read(activityProvider.notifier)
                        .finishWorkout(date, seconds);
                    context.pop();
                  },
                ),
              );
            },
            child: Text(
              "Finish",
              style: TextStyle(
                color: Colors.red.shade400,
                fontWeight: FontWeight.w400,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            delegate: StickyTimerWidget(timeLabel: _formatTime(seconds)),
            pinned: true,
          ),
          if (activeWorkout.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false, // Essential to prevent layoutExtent errors
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _EmptyMessage(),
                  const SizedBox(height: 20),
                  // Place the first "Add" button INSIDE the fill remaining area
                  TextButton(
                    onPressed: () {
                      GoRouter.of(context).push('/search');
                    },
                    child: const Text("Add First Exercise"),
                  ),
                ],
              ),
            )
          else ...[
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverList.builder(
                itemCount: activeWorkout.length,
                itemBuilder: (context, index) {
                  if (index >= activeWorkout.length) {
                    return const SizedBox.shrink();
                  }
                  return WorkoutLogCard(logIndex: index);
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () {
                    GoRouter.of(context).push('/search');
                  },
                  child: Text("Add"),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// class _WorkoutLogCard extends StatelessWidget {
//   final WorkoutLog log;
//   final int index;

//   const _WorkoutLogCard(this.log, this.index);

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               log.exerciseId, // Ideally fetch exercise name from a central list
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//             const Divider(),
//             // Displaying sets
//             ...log.sets.asMap().entries.map((entry) {
//               int setIdx = entry.key;
//               var set = entry.value;
//               return Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 4.0),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 10,
//                       child: Text(
//                         "${setIdx + 1}",
//                         style: const TextStyle(fontSize: 10),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(child: Text("${set.weight} kg")),
//                     Expanded(child: Text("${set.reps} reps")),
//                   ],
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _EmptyMessage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: SvgPicture.asset("assets/images/dumbbell.svg"),
    );
  }
}

class _DialogueBox extends StatelessWidget {
  final VoidCallback onConfirm;
  final String title;
  final String content;

  const _DialogueBox({
    required this.onConfirm,
    // ignore: unused_element_parameter
    this.title = "Finish Workout?",
    // ignore: unused_element_parameter
    this.content = "Are you sure you want to end your current session?",
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), // Close dialog
          child: const Text("CANCEL"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(),
          onPressed: () {
            Navigator.pop(context);
            onConfirm(); // Trigger the finish logic
          },
          child: const Text("CONFIRM"),
        ),
      ],
    );
  }
}
