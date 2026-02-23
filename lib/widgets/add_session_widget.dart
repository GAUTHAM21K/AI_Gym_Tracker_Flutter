import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AddSessionWidget extends ConsumerWidget {
  const AddSessionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).push('/live_workout');
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),

          alignment: Alignment.center,
          child: Icon(
            Icons.add,
            size: 150,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ),
    );
  }
}
