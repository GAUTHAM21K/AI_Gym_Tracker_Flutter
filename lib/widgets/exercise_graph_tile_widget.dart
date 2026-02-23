import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:gymtracker/model/workout_log_model.dart';

class ExerciseProgressGraph extends StatelessWidget {
  final List<WorkoutLog> logs;

  ExerciseProgressGraph({required this.logs});

  @override
  Widget build(BuildContext context) {
    List<FlSpot> strengthSpots = [];
    List<FlSpot> repSpots = [];

    for (int i = 0; i < logs.length; i++) {
      // 1. Strength: Find the heaviest weight in the session
      double maxWeight = logs[i].sets.isNotEmpty
          ? logs[i].sets.map((s) => s.weight).reduce((a, b) => a > b ? a : b)
          : 0.0;
      strengthSpots.add(FlSpot(i.toDouble(), maxWeight));

      // 2. Reps: Sum total reps for the session
      double totalReps = logs[i].sets.fold(
        0,
        (sum, set) => sum + set.reps.toDouble(),
      );
      repSpots.add(FlSpot(i.toDouble(), totalReps));
    }

    return LineChart(
      LineChartData(
        lineTouchData: const LineTouchData(enabled: true),
        gridData: const FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          // Left Axis: Weight (kg)
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 35,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}kg',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  fontSize: 10,
                ),
              ),
            ),
          ),
          // Right Axis: Total Reps
          rightTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}r',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 10,
                ),
              ),
            ),
          ),
          // Bottom Axis: Session Count
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => Text(
                'S${value.toInt() + 1}',
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        lineBarsData: [
          // Strength Line
          LineChartBarData(
            spots: strengthSpots,
            isCurved: true,
            color: Theme.of(context).colorScheme.primary,
            barWidth: 3,
            dotData: const FlDotData(show: true),
          ),
          // Reps Line
          LineChartBarData(
            spots: repSpots,
            isCurved: true,
            color: Colors.white.withOpacity(0.2),
            barWidth: 2,
            dashArray: [5, 5],
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }
}
