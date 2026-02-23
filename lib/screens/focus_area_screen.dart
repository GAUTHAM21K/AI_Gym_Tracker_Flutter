import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:gymtracker/provider/user_provider.dart';

class EditFocusArea extends ConsumerStatefulWidget {
  const EditFocusArea({super.key});

  @override
  ConsumerState<EditFocusArea> createState() => _EditFocusAreaState();
}

class _EditFocusAreaState extends ConsumerState<EditFocusArea> {
  final List<Map<String, String>> _muscleGroups = [
    {'name': 'Chest', 'image': 'assets/images/chest.jpg'},
    {'name': 'Back', 'image': 'assets/images/back.jpg'},
    {'name': 'Shoulders', 'image': 'assets/images/shoulders.jpg'},
    {'name': 'Biceps', 'image': 'assets/images/biceps.jpg'},
    {'name': 'Triceps', 'image': 'assets/images/triceps.jpg'},
    {'name': 'Forearms', 'image': 'assets/images/forearms.jpg'},
    {'name': 'Quads', 'image': 'assets/images/quads.jpg'},
    {'name': 'Hamstrings', 'image': 'assets/images/hamstrings.jpg'},
    {'name': 'Calves', 'image': 'assets/images/calves.jpg'},
    {'name': 'Abs', 'image': 'assets/images/abs.jpg'},
    {'name': 'Lower Back', 'image': 'assets/images/lower_back.jpg'},
    {'name': 'Glutes', 'image': 'assets/images/glutes.jpg'},
  ];
  List<String> focusArea = [];

  @override
  void initState() {
    super.initState();
    // 1. Get the current profile from the provider
    final profile = ref.read(userProvider)['user_profile'] as UserProfile;

    // 2. Initialize the local list with a COPY of the saved focus areas
    // We use List.from to avoid mutating the provider state directly
    focusArea = List.from(profile.focusAreas);
  }

  void _saveData() {
    // 1. Parse controllers and handle potential null/empty strings
    final updatedProfile = UserProfile(
      name: (ref.read(userProvider)['user_profile'] as UserProfile).name,
      weightKg:
          (ref.read(userProvider)['user_profile'] as UserProfile).weightKg,
      heightCm:
          (ref.read(userProvider)['user_profile'] as UserProfile).heightCm,
      experienceLevel: (ref.read(userProvider)['user_profile'] as UserProfile)
          .experienceLevel,
      fitnessGoal:
          (ref.read(userProvider)['user_profile'] as UserProfile).fitnessGoal,
      focusAreas: focusArea,
    );

    // 2. Call the specialized logic method
    ref.read(userProvider.notifier).updateData(updatedProfile);

    context.pop();
  }

  void _toggleArea(String area) {
    setState(() {
      if (focusArea.contains(area)) {
        focusArea.remove(area);
      } else {
        focusArea.add(area);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Focus Area", style: theme.textTheme.headlineMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: _saveData,
            child: const Text("Save", style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
      body: // Inside _saveData, update how you access the name
          // name: _muscleGroups[index]['name']!
          GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 items per row
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5, // Lower ratio = taller/bigger items
            ),
            itemCount: _muscleGroups.length,
            itemBuilder: (context, index) {
              final area = _muscleGroups[index]['name']!;
              final imagePath = _muscleGroups[index]['image']!;
              final isSelected = focusArea.contains(area);

              return GestureDetector(
                onTap: () => _toggleArea(area),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                      // Apply a dark tint to make text readable
                      colorFilter: ColorFilter.mode(
                        isSelected
                            ? theme.colorScheme.primary.withOpacity(0.6)
                            : Colors.black.withOpacity(0.4),
                        BlendMode.darken,
                      ),
                    ),
                    border: Border.all(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: Text(
                    area.toUpperCase(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
