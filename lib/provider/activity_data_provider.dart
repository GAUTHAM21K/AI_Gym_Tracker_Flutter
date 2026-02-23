import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';

final activityProvider = NotifierProvider<ActivityNotifier, Map<DateTime, int>>(
  ActivityNotifier.new,
);

class ActivityNotifier extends Notifier<Map<DateTime, int>> {
  late Box box = Hive.box('activityData');

  @override
  Map<DateTime, int> build() {
    generateMockData();
    return _loadData();
  }

  Map<DateTime, int> _loadData() {
    final Map<DateTime, int> data = {};
    for (var key in box.keys) {
      if (key is String) {
        final date = DateTime.tryParse(key);
        if (date != null) {
          data[date] = box.get(key) as int;
        }
      }
    }
    return data;
  }

  void finishWorkout(DateTime date, int seconds) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final String key = normalizedDate.toIso8601String();

    final int currentSeconds = box.get(key, defaultValue: 0) as int;

    // Sum the new workout time with the existing time
    box.put(key, currentSeconds + seconds);
    state = _loadData();
  }

  void generateMockData({int daysBack = 90}) {
    final random = Random();
    final now = DateTime.now();

    for (int i = 0; i <= daysBack; i++) {
      // Create a date for each day moving backwards
      final date = now.subtract(Duration(days: i));
      final normalizedDate = DateTime(date.year, date.month, date.day);
      final String key = normalizedDate.toIso8601String();

      // Generate random activity:
      // 30% chance of 0 (rest day), otherwise 10-60 mins of activity
      final hasActivity = random.nextDouble() > 0.3;
      final mockSeconds = hasActivity ? (600 + random.nextInt(3000)) : 0;

      if (mockSeconds > 0) {
        box.put(key, mockSeconds);
      } else {
        box.delete(key); // Keep the DB clean if it's a "rest day"
      }
    }

    // Refresh the state so the UI updates immediately
    state = _loadData();
  }
}
