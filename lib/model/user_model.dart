import 'package:hive/hive.dart';

// This name must match your filename (e.g., user_profile.dart -> user_profile.g.dart)
part 'user_model.g.dart';

@HiveType(typeId: 2) // Choose a unique ID for this model
class UserProfile extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final double? weightKg;

  @HiveField(2)
  final double? heightCm;

  @HiveField(3)
  final String fitnessGoal;

  @HiveField(4)
  final String experienceLevel;

  @HiveField(5)
  final List<String> focusAreas;

  @HiveField(6)
  final String? profilePicturePath;

  UserProfile({
    required this.name,
    this.weightKg,
    this.heightCm,
    required this.fitnessGoal,
    required this.experienceLevel,
    required this.focusAreas,
    this.profilePicturePath,
  });
}
