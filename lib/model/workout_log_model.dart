import 'package:hive/hive.dart';
import 'package:gymtracker/model/set_entery_model.dart';

part 'workout_log_model.g.dart'; // Run build_runner to generate this

@HiveType(typeId: 0) // Each class needs a unique typeId
class WorkoutLog extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String exerciseId;
  @HiveField(2)
  final List<SetEntry> sets;
  @HiveField(3)
  final DateTime date;
  @HiveField(4)
  final String? note;

  WorkoutLog({
    required this.id,
    required this.exerciseId,
    required this.sets,
    required this.date,
    this.note,
  });
}
