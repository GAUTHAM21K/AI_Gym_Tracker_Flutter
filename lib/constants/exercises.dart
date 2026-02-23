import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/exercise_model.dart';

final allExercisesProvider = Provider<List<Exercise>>((ref) {
  return [
    // ================= CHEST =================
    Exercise(
      id: '1',
      name: 'Barbell Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '2',
      name: 'Incline Barbell Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '3',
      name: 'Decline Barbell Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Barbell',
    ),

    Exercise(
      id: '4',
      name: 'Dumbbell Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '5',
      name: 'Incline Dumbbell Press',
      muscleGroup: 'Chest',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '6',
      name: 'Decline Dumbbell Press',
      muscleGroup: 'Chest',
      equipment: 'Dumbbell',
    ),

    Exercise(
      id: '7',
      name: 'Machine Chest Press',
      muscleGroup: 'Chest',
      equipment: 'Machine',
    ),
    Exercise(
      id: '8',
      name: 'Pec Deck Fly',
      muscleGroup: 'Chest',
      equipment: 'Machine',
    ),
    Exercise(
      id: '9',
      name: 'Cable Fly (High)',
      muscleGroup: 'Chest',
      equipment: 'Cable',
    ),
    Exercise(
      id: '10',
      name: 'Cable Fly (Mid)',
      muscleGroup: 'Chest',
      equipment: 'Cable',
    ),
    Exercise(
      id: '11',
      name: 'Cable Fly (Low)',
      muscleGroup: 'Chest',
      equipment: 'Cable',
    ),

    Exercise(
      id: '12',
      name: 'Push-Ups',
      muscleGroup: 'Chest',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '13',
      name: 'Incline Push-Ups',
      muscleGroup: 'Chest',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '14',
      name: 'Decline Push-Ups',
      muscleGroup: 'Chest',
      equipment: 'Bodyweight',
    ),

    // ================= BACK =================
    Exercise(
      id: '15',
      name: 'Deadlift',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '16',
      name: 'Romanian Deadlift',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '17',
      name: 'Rack Pull',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),

    Exercise(
      id: '18',
      name: 'Bent Over Row',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '19',
      name: 'Pendlay Row',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),

    Exercise(
      id: '20',
      name: 'One-Arm Dumbbell Row',
      muscleGroup: 'Back',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '21',
      name: 'Chest-Supported Dumbbell Row',
      muscleGroup: 'Back',
      equipment: 'Dumbbell',
    ),

    Exercise(
      id: '22',
      name: 'Lat Pulldown (Wide)',
      muscleGroup: 'Back',
      equipment: 'Machine',
    ),
    Exercise(
      id: '23',
      name: 'Lat Pulldown (Close)',
      muscleGroup: 'Back',
      equipment: 'Machine',
    ),
    Exercise(
      id: '24',
      name: 'Seated Cable Row',
      muscleGroup: 'Back',
      equipment: 'Cable',
    ),
    Exercise(
      id: '25',
      name: 'Straight Arm Pulldown',
      muscleGroup: 'Back',
      equipment: 'Cable',
    ),

    Exercise(
      id: '26',
      name: 'Pull-Ups',
      muscleGroup: 'Back',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '27',
      name: 'Chin-Ups',
      muscleGroup: 'Back',
      equipment: 'Bodyweight',
    ),

    // ================= LEGS =================
    Exercise(
      id: '28',
      name: 'Back Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '29',
      name: 'Front Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '30',
      name: 'Box Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),

    Exercise(
      id: '31',
      name: 'Leg Press',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),
    Exercise(
      id: '32',
      name: 'Hack Squat',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),

    Exercise(
      id: '33',
      name: 'Walking Lunges',
      muscleGroup: 'Legs',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '34',
      name: 'Reverse Lunges',
      muscleGroup: 'Legs',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '35',
      name: 'Bulgarian Split Squat',
      muscleGroup: 'Legs',
      equipment: 'Bodyweight',
    ),

    Exercise(
      id: '36',
      name: 'Leg Curl (Seated)',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),
    Exercise(
      id: '37',
      name: 'Leg Curl (Lying)',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),
    Exercise(
      id: '38',
      name: 'Leg Extension',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),

    Exercise(
      id: '39',
      name: 'Standing Calf Raise',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),
    Exercise(
      id: '40',
      name: 'Seated Calf Raise',
      muscleGroup: 'Legs',
      equipment: 'Machine',
    ),

    // ================= SHOULDERS =================
    Exercise(
      id: '41',
      name: 'Overhead Press',
      muscleGroup: 'Shoulders',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '42',
      name: 'Seated Dumbbell Shoulder Press',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '43',
      name: 'Arnold Press',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),

    Exercise(
      id: '44',
      name: 'Lateral Raise',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '45',
      name: 'Cable Lateral Raise',
      muscleGroup: 'Shoulders',
      equipment: 'Cable',
    ),

    Exercise(
      id: '46',
      name: 'Front Raise',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '47',
      name: 'Rear Delt Fly',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '48',
      name: 'Face Pulls',
      muscleGroup: 'Shoulders',
      equipment: 'Cable',
    ),

    // ================= ARMS =================
    Exercise(
      id: '49',
      name: 'Barbell Curl',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '50',
      name: 'EZ-Bar Curl',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '51',
      name: 'Hammer Curl',
      muscleGroup: 'Arms',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '52',
      name: 'Incline Dumbbell Curl',
      muscleGroup: 'Arms',
      equipment: 'Dumbbell',
    ),

    Exercise(
      id: '53',
      name: 'Tricep Pushdown',
      muscleGroup: 'Arms',
      equipment: 'Cable',
    ),
    Exercise(
      id: '54',
      name: 'Overhead Tricep Extension',
      muscleGroup: 'Arms',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '55',
      name: 'Skull Crushers',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '56',
      name: 'Dips',
      muscleGroup: 'Arms',
      equipment: 'Bodyweight',
    ),

    // ================= CORE =================
    Exercise(
      id: '57',
      name: 'Plank',
      muscleGroup: 'Core',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '58',
      name: 'Side Plank',
      muscleGroup: 'Core',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '59',
      name: 'Hanging Leg Raise',
      muscleGroup: 'Core',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '60',
      name: 'Cable Crunch',
      muscleGroup: 'Core',
      equipment: 'Cable',
    ),
    Exercise(
      id: '61',
      name: 'Ab Wheel Rollout',
      muscleGroup: 'Core',
      equipment: 'Bodyweight',
    ),
    Exercise(
      id: '62',
      name: 'Russian Twist',
      muscleGroup: 'Core',
      equipment: 'Bodyweight',
    ),

    Exercise(
      id: '63',
      name: 'Preacher Curl(EZ-bar)',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '64',
      name: 'Preacher Curl(Machine)',
      muscleGroup: 'Arms',
      equipment: 'Machine',
    ),
    Exercise(
      id: '63',
      name: 'Cable Curl',
      muscleGroup: 'Arms',
      equipment: 'Machine',
    ),
  ];
});

final chestExcerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '5',
      name: 'Incline Dumbbell Press',
      muscleGroup: 'Chest',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '7',
      name: 'Machine Chest Press',
      muscleGroup: 'Chest',
      equipment: 'Machine',
    ),
    Exercise(
      id: '11',
      name: 'Cable Fly (Low)',
      muscleGroup: 'Chest',
      equipment: 'Cable',
    ),
  ];
});

final backExerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '22',
      name: 'Lat Pulldown (Wide)',
      muscleGroup: 'Back',
      equipment: 'Machine',
    ),
    Exercise(
      id: '24',
      name: 'Seated Cable Row',
      muscleGroup: 'Back',
      equipment: 'Cable',
    ),
    Exercise(
      id: '18',
      name: 'Bent Over Row',
      muscleGroup: 'Back',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '23',
      name: 'Lat Pulldown (Close)',
      muscleGroup: 'Back',
      equipment: 'Machine',
    ),
  ];
});

final armExerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '63',
      name: 'Preacher Curl(EZ-bar)',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '63',
      name: 'Cable Curl',
      muscleGroup: 'Arms',
      equipment: 'Machine',
    ),
    Exercise(
      id: '52',
      name: 'Incline Dumbbell Curl',
      muscleGroup: 'Arms',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '53',
      name: 'Tricep Pushdown',
      muscleGroup: 'Arms',
      equipment: 'Cable',
    ),
    Exercise(
      id: '55',
      name: 'Skull Crushers',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
  ];
});

final legExerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '28',
      name: 'Back Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '29',
      name: 'Front Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '30',
      name: 'Box Squat',
      muscleGroup: 'Legs',
      equipment: 'Barbell',
    ),
  ];
});

final pushExerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '1',
      name: 'Barbell Bench Press',
      muscleGroup: 'Chest',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '42',
      name: 'Seated Dumbbell Shoulder Press',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '44',
      name: 'Lateral Raise',
      muscleGroup: 'Shoulders',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '53',
      name: 'Tricep Pushdown',
      muscleGroup: 'Arms',
      equipment: 'Cable',
    ),
    Exercise(
      id: '12',
      name: 'Push-Ups',
      muscleGroup: 'Chest',
      equipment: 'Bodyweight',
    ),
  ];
});

final pullExerciseProvider = Provider<List<Exercise>>((ref) {
  return [
    Exercise(
      id: '22',
      name: 'Lat Pulldown (Wide)',
      muscleGroup: 'Back',
      equipment: 'Machine',
    ),
    Exercise(
      id: '20',
      name: 'One-Arm Dumbbell Row',
      muscleGroup: 'Back',
      equipment: 'Dumbbell',
    ),
    Exercise(
      id: '48',
      name: 'Face Pulls',
      muscleGroup: 'Shoulders',
      equipment: 'Cable',
    ),
    Exercise(
      id: '49',
      name: 'Barbell Curl',
      muscleGroup: 'Arms',
      equipment: 'Barbell',
    ),
    Exercise(
      id: '51',
      name: 'Hammer Curl',
      muscleGroup: 'Arms',
      equipment: 'Dumbbell',
    ),
  ];
});
