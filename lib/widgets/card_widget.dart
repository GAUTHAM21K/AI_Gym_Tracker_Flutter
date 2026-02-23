import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final Widget img;
  final String title;
  final VoidCallback onTap;

  const CardWidget({
    super.key,
    required this.img,
    required this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            // Fixed: Use the 'image' widget directly
            SizedBox(width: 50, height: 50, child: img),
            const SizedBox(width: 16),
            Text(title, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
