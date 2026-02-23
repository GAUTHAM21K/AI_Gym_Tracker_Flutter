import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive/hive.dart';

class UserProvider extends Notifier<Map<dynamic, dynamic>> {
  late Box<UserProfile> box;

  @override
  Map<dynamic, dynamic> build() {
    box = Hive.box<UserProfile>('userProfileBox');
    final data = box.toMap();
    if (!data.containsKey('user_profile')) {
      _seedHardcodedData();
    }

    return _loadData();
  }

  Map<dynamic, dynamic> _loadData() {
    final data = box.toMap();
    return data;
  }

  void updateData(UserProfile profile) {
    box.put('user_profile', profile);

    // 2. Update UI State (Riverpod)
    state = {...state, 'user_profile': profile};
  }

  void _seedHardcodedData() {
    final profile = UserProfile(
      name: ' ',
      weightKg: 75.0,
      heightCm: 180.0,
      fitnessGoal: 'Muscle Gain',
      experienceLevel: 'Intermediate',
      focusAreas: ['Chest', 'Back', 'Legs'],
    );

    try {
      box.put('user_profile', profile); //
    } catch (e) {
      debugPrint("Write Error: $e");
    }
    state = {'user_profile': profile};
  }

  Future<void> updateProfilePicture(UserProfile user) async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 500, // Optional: Resize to save space in storage
      imageQuality: 80,
    );

    if (image != null) {
      final updatedUser = UserProfile(
        name: user.name,
        fitnessGoal: user.fitnessGoal,
        experienceLevel: user.experienceLevel,
        focusAreas: user.focusAreas,
        weightKg: user.weightKg,
        heightCm: user.heightCm,
        profilePicturePath: image.path, // The new local path
      );

      // 3. Save to Hive
      var box = Hive.box<UserProfile>('userProfileBox');
      await box.put('user_profile', updatedUser);

      state = {...state, 'user_profile': updatedUser};

      print("Profile picture updated to: ${image.path}");
    }
  }
}

final userProvider = NotifierProvider<UserProvider, Map<dynamic, dynamic>>(
  UserProvider.new,
);
