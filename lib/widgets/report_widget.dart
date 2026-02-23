import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/provider/activity_data_provider.dart';
import 'package:intl/intl.dart';

class ReportWidget extends ConsumerWidget {
  const ReportWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final activityData = ref.watch(activityProvider);
    final List<DateTime> lastSevenDays = List.generate(7, (index) {
      final date = DateTime.now().subtract(Duration(days: 6 - index));
      return DateTime(date.year, date.month, date.day);
    });

    return AspectRatio(
      aspectRatio: 1.7,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: colorScheme.surfaceContainer,
          ),
          padding: const EdgeInsets.all(16.0),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 3600,
              barGroups: lastSevenDays.asMap().entries.map((entry) {
                int index = entry.key;
                DateTime date = entry.value;
                final int totalSeconds = activityData[date] ?? 0;

                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: totalSeconds.toDouble(),
                      // Use primary color for the bars to match the dashboard
                      color: colorScheme.primary,
                      width:
                          22, // Increased width for the "chunkier" look in the image
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      // Removed backDrawRodData to match the reference image's clean background
                    ),
                  ],
                );
              }).toList(),
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                show: true,
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      // value corresponds to the 'x' index in BarChartGroupData
                      final DateTime date = lastSevenDays[value.toInt()];
                      return SideTitleWidget(
                        meta: meta,
                        space: 8,
                        child: Text(
                          DateFormat(
                            'EEE',
                          ).format(date).toUpperCase(), // e.g., MON, TUE
                          style: TextStyle(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
