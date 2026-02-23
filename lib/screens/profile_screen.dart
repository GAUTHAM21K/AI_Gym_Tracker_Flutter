import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:gymtracker/provider/user_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Note: Using ProviderScope/Consumer to watch your provider
    return Consumer(
      builder: (context, ref, child) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final user = ref.watch(userProvider);
        final UserProfile profile = user['user_profile'] as UserProfile;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Column(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: _buildHeader(colorScheme, profile, ref, context),
                ),
              ),
              const SizedBox(height: 36),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          _buildSectionLabel("Personal Info"),
                          _buildProfileTile(
                            context,
                            icon: Icons.person_outline,
                            title: "Your name",
                            subtitle: profile.name,
                            ontap: () =>
                                GoRouter.of(context).push('/edit-profile'),
                          ),
                          _buildProfileTile(
                            context,
                            icon: Icons.precision_manufacturing,
                            title: "Focus Areas",
                            subtitle: profile.focusAreas.join(", "),
                            ontap: () =>
                                GoRouter.of(context).push('/focus-area'),
                          ),
                          _buildProfileTile(
                            context,
                            icon: Icons.info,
                            title: "About",
                            subtitle: "View About",
                            ontap: () =>
                                GoRouter.of(context).push('/about-screen'),
                          ),
                          const SizedBox(height: 40),
                          _buildAICoachButton(context, colorScheme),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback ontap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        child: Icon(icon, color: Theme.of(context).colorScheme.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: ontap,
    );
  }

  Widget _buildAICoachButton(BuildContext context, ColorScheme colorScheme) {
    return GestureDetector(
      onTap: () => GoRouter.of(context).push('/ai-screen'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: colorScheme.primary.withOpacity(0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "AI Coaching Feedback",
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Tap to analyze your workouts",
                    style: TextStyle(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.auto_awesome,
              color: colorScheme.primary.withOpacity(0.6),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    ColorScheme colorScheme,
    UserProfile profile,
    WidgetRef ref,
    BuildContext context,
  ) {
    return Column(
      children: [
        const Text(
          "My account",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Stack(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: (profile.profilePicturePath != null)
                  ? FileImage(File(profile.profilePicturePath!))
                        as ImageProvider
                  : const AssetImage('assets/images/profile.jpg'),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                  onPressed: () => ref
                      .read(userProvider.notifier)
                      .updateProfilePicture(profile),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
