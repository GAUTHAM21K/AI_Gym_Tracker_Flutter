import 'package:hive/hive.dart';

part 'set_entery_model.g.dart';

@HiveType(typeId: 1)
class SetEntry {
  @HiveField(0)
  final double weight;
  @HiveField(1)
  final int reps;
  @HiveField(2)
  final DateTime timestamp;
  @HiveField(3)
  final bool isCompleted; // Add this field

  SetEntry({
    required this.weight,
    required this.reps,
    required this.timestamp,
    this.isCompleted = false, // Default to false
  });
}
