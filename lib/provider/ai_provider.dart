import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repository/dio_services.dart';

final aiServiceProvider = Provider((ref) => OpenRouterService());

// We use a family provider so we can pass the prompt dynamically
final aiFeedbackProvider = FutureProvider.family<String, String>((
  ref,
  prompt,
) async {
  final service = ref.watch(aiServiceProvider);
  return service.getWorkoutFeedback(prompt);
});
