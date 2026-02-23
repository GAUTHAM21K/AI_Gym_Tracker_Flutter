import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gymtracker/constants/exercises.dart';
import 'package:gymtracker/model/set_entery_model.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:gymtracker/provider/active_workout_provider.dart';
import 'package:gymtracker/provider/logs_provider.dart';

class WorkoutLogCard extends ConsumerWidget {
  final int logIndex;

  const WorkoutLogCard({required this.logIndex, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Only watch the exercise ID and the number of sets.
    // This prevents the card from rebuilding every time a weight/rep value changes.
    final exerciseData = ref.watch(
      activeWorkoutProvider.select((s) {
        if (logIndex < 0 || logIndex >= s.length) return null;
        return (id: s[logIndex].exerciseId, setCount: s[logIndex].sets.length);
      }),
    );

    if (exerciseData == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final exerciseName = ref.watch(
      allExercisesProvider.select(
        (list) => list
            .firstWhere(
              (e) => e.id == exerciseData.id,
              orElse: () => list.first,
            )
            .name,
      ),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outline.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _CardHeader(exerciseName: exerciseName, logIndex: logIndex),
            const SizedBox(height: 16),
            _SetHeaderRow(),
            const Divider(height: 24, thickness: 0.5),
            // 2. Generate rows based on count.
            // The individual rows will watch their own specific state.
            ...List.generate(
              exerciseData.setCount,
              (setIdx) => _WorkoutSetRow(
                key: ValueKey("row_${logIndex}_$setIdx"),
                logIndex: logIndex,
                setIdx: setIdx,
                exerciseId: exerciseData.id,
              ),
            ),
            const SizedBox(height: 16),
            _buildAddSetButton(ref, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildAddSetButton(WidgetRef ref, ColorScheme colorScheme) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {
          FocusManager.instance.primaryFocus?.unfocus();
          ref.read(activeWorkoutProvider.notifier).addSet(logIndex);
        },
        style: TextButton.styleFrom(
          backgroundColor: colorScheme.primary.withOpacity(0.1),
          foregroundColor: colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "+ Add Set",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _WorkoutSetRow extends ConsumerWidget {
  final int logIndex;
  final int setIdx;
  final String exerciseId;

  const _WorkoutSetRow({
    super.key,
    required this.logIndex,
    required this.setIdx,
    required this.exerciseId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    // Watch ONLY this specific set's values
    final set = ref.watch(
      activeWorkoutProvider.select((s) {
        // Check if the log still exists and if the set index is still valid
        if (logIndex < 0 ||
            logIndex >= s.length ||
            setIdx < 0 ||
            setIdx >= s[logIndex].sets.length) {
          // Return a dummy set to prevent the RangeError crash during unmounting
          return SetEntry(weight: 0, reps: 0, timestamp: DateTime.now());
        }
        return s[logIndex].sets[setIdx];
      }),
    );

    // Find previous log hint
    final previousLog = ref.watch(
      workoutLogsProvider.select(
        (allHistory) => allHistory.firstWhere(
          (h) => h.exerciseId == exerciseId,
          orElse: () =>
              WorkoutLog(id: '', exerciseId: '', sets: [], date: DateTime(0)),
        ),
      ),
    );

    String prevWeightHint = "-";
    String prevRepsHint = "-";

    if (previousLog.sets.isNotEmpty) {
      // If we have data for this specific set index, use it.
      // Otherwise, use the data from the last set of the previous session.
      final hintSet = setIdx < previousLog.sets.length
          ? previousLog.sets[setIdx]
          : previousLog.sets.last;

      prevWeightHint = hintSet.weight.toString();
      prevRepsHint = hintSet.reps.toString();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Center(
              child: Text(
                "${setIdx + 1}",
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: _SetInputField(
              hint: prevWeightHint,
              initialValue: set.weight > 0 ? set.weight.toString() : "",
              isCompleted: set.isCompleted,
              onChanged: (val) {
                final weight = double.tryParse(val) ?? 0;
                ref
                    .read(activeWorkoutProvider.notifier)
                    .updateSet(logIndex, setIdx, weight, set.reps);
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _SetInputField(
              hint: prevRepsHint,
              initialValue: set.reps > 0 ? set.reps.toString() : "",
              isCompleted: set.isCompleted,
              onChanged: (val) {
                final reps = int.tryParse(val) ?? 0;
                ref
                    .read(activeWorkoutProvider.notifier)
                    .updateSet(logIndex, setIdx, set.weight, reps);
              },
            ),
          ),
          IconButton(
            icon: Icon(
              set.isCompleted ? Icons.check_circle : Icons.check_circle_outline,
              color: set.isCompleted
                  ? colorScheme.primary
                  : colorScheme.onSurface.withOpacity(0.2),
            ),
            onPressed: () {
              FocusScope.of(context).unfocus();
              ref
                  .read(activeWorkoutProvider.notifier)
                  .toggleSetComplete(logIndex, setIdx);
            },
          ),
          IconButton(
            icon: Icon(
              Icons.remove_circle_outline,
              color: Colors.red.withOpacity(0.5),
              size: 20,
            ),
            onPressed: () {
              FocusScope.of(context).unfocus();
              ref
                  .read(activeWorkoutProvider.notifier)
                  .removeSet(logIndex, setIdx);
            },
          ),
        ],
      ),
    );
  }
}

class _SetInputField extends StatefulWidget {
  final String hint;
  final String initialValue;
  final bool isCompleted;
  final ValueChanged<String> onChanged;

  const _SetInputField({
    required this.hint,
    required this.initialValue,
    required this.isCompleted,
    required this.onChanged,
  });

  @override
  State<_SetInputField> createState() => _SetInputFieldState();
}

class _SetInputFieldState extends State<_SetInputField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _focusNode = FocusNode();

    // Crucial: Only update from outside if NOT focused
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        widget.onChanged(_controller.text);
      }
    });
  }

  @override
  void didUpdateWidget(_SetInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ONLY sync text if the value changed from the provider AND user isn't typing
    if (widget.initialValue != _controller.text && !_focusNode.hasFocus) {
      _controller.text = widget.initialValue;
    }
  }

  void _onChanged(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      widget.onChanged(value);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextFormField(
      controller: _controller,
      focusNode: _focusNode,
      textAlign: TextAlign.center,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.done,
      onChanged: _onChanged,
      onTapOutside: (_) => _focusNode.unfocus(),
      onFieldSubmitted: (v) {
        _focusNode.unfocus();
        widget.onChanged(v);
      },
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: widget.isCompleted ? Colors.black : colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        hintText: widget.hint,
        filled: true,
        fillColor: widget.isCompleted
            ? colorScheme.primary
            : colorScheme.surfaceContainerHighest.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// Helper Widgets for cleaner main build
class _CardHeader extends ConsumerWidget {
  final String exerciseName;
  final int logIndex;
  const _CardHeader({required this.exerciseName, required this.logIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            exerciseName,
            style: Theme.of(context).textTheme.headlineMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        PopupMenuButton(
          onSelected: (v) =>
              ref.read(activeWorkoutProvider.notifier).removeExercise(logIndex),
          itemBuilder: (c) => [
            const PopupMenuItem(
              value: 'd',
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ],
    );
  }
}

class _SetHeaderRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(
          width: 50,
          child: Text(
            "SET",
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            "WEIGHT (kg)",
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            "REPS",
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 80),
      ],
    );
  }
}
