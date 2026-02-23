import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Assuming your provider path remains the same
import 'package:gymtracker/provider/activity_data_provider.dart';

class CalenderWidget extends ConsumerWidget {
  const CalenderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final activityData = ref.watch(activityProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 12.0),
        child: HeatMap(
          showText: false,
          textColor: colorScheme.onSurface,
          showColorTip: false,
          datasets: activityData,

          colorsets: {1: colorScheme.primary},
          colorMode: ColorMode.color,

          defaultColor: colorScheme.onSurface.withOpacity(0.08),
          size: 25,
          margin: const EdgeInsets.all(3),
          borderRadius: 10, // Circular dots as seen in the workout dashboard
          scrollable: true,
        ),
      ),
    );
  }
}
