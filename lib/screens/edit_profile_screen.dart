import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:gymtracker/provider/user_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;

  double _experienceValue = 0; // 0: Beginner, 1: Intermediate, 2: Advanced
  String? _selectedGoal;

  final List<String> _experienceLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];
  final List<String> _fitnessGoals = [
    'Weight Loss',
    'Muscle Gain',
    'Endurance',
    'Flexibility',
    'Strength',
    'Powerlifting',
    'Yoga',
    'HIIT',
    'Marathon',
    'Bodybuilding',
    'Health',
    'Maintenance',
  ];

  @override
  void initState() {
    super.initState();
    final userProfile = ref.read(userProvider)['user_profile'] as UserProfile;
    _nameController = TextEditingController(text: userProfile.name);
    _heightController = TextEditingController(
      text: userProfile.heightCm.toString(),
    );
    _weightController = TextEditingController(
      text: userProfile.weightKg.toString(),
    );
    _experienceValue = _experienceLevels
        .indexOf(userProfile.experienceLevel)
        .toDouble()
        .clamp(0, 2);
    _selectedGoal = userProfile.fitnessGoal;
  }

  void _saveData() {
    // 1. Parse controllers and handle potential null/empty strings
    final updatedProfile = UserProfile(
      name: _nameController.text,
      weightKg: double.tryParse(_weightController.text) ?? 0.0,
      heightCm: double.tryParse(_heightController.text) ?? 0.0,
      experienceLevel: _experienceLevels[_experienceValue.toInt()],
      fitnessGoal: _selectedGoal ?? 'Health',
      focusAreas:
          (ref.read(userProvider)['user_profile'] as UserProfile).focusAreas,
    );

    // 2. Call the specialized logic method
    ref.read(userProvider.notifier).updateData(updatedProfile);

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profile", style: theme.textTheme.headlineMedium),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            GoRouter.of(context).pop();
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: "Full Name"),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _weightController,
                  decoration: const InputDecoration(labelText: "Weight (kg)"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextFormField(
                  controller: _heightController,
                  decoration: const InputDecoration(labelText: "Height (cm)"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          Text(
            "Experience: ${_experienceLevels[_experienceValue.toInt()]}",
            style: theme.textTheme.titleMedium,
          ),
          Slider(
            value: _experienceValue,
            min: 0,
            max: 2,
            divisions: 2,
            onChanged: (val) => setState(() => _experienceValue = val),
          ),

          const SizedBox(height: 24),
          Text("Select Fitness Goal", style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 3,
            ),
            itemCount: _fitnessGoals.length,
            itemBuilder: (context, index) {
              final goal = _fitnessGoals[index];
              final isSelected = _selectedGoal == goal;
              return GestureDetector(
                onTap: () => setState(() => _selectedGoal = goal),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.dividerColor,
                    ),
                  ),
                  child: Text(
                    goal,
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _saveData,
            child: const Text("Save Changes"),
          ),
        ],
      ),
    );
  }
}
