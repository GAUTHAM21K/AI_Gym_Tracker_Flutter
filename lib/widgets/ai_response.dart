import 'package:flutter/material.dart';

class FeedbackCard extends StatelessWidget {
  final String aiResponse;

  const FeedbackCard({super.key, required this.aiResponse});

  @override
  Widget build(BuildContext context) {
    // Splitting response assuming AI follows the "Summary \n Bullet Points" format
    final parts = aiResponse.split('\n');
    final summary = parts.isNotEmpty ? parts[0] : 'No summary available.';
    final bullets = parts.length > 1
        ? parts.sublist(1).where((s) => s.trim().isNotEmpty).toList()
        : [];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
                ),
                SizedBox(width: 8),
                Text(
                  'AI Coach Feedback',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            Divider(height: 24),
            // One sentence summary
            Text(
              summary,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
              ),
            ),
            SizedBox(height: 16),
            // Bullet points for improvement
            ...bullets.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        point.replaceFirst(
                          RegExp(r'^[\s*-]+'),
                          '',
                        ), // Clean leading symbols
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
