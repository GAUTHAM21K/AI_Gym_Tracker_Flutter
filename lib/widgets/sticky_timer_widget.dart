import 'package:flutter/material.dart';

class StickyTimerWidget extends SliverPersistentHeaderDelegate {
  final String timeLabel;

  StickyTimerWidget({required this.timeLabel});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return SizedBox(
      height: maxExtent,
      child: Container(
        color: colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(timeLabel),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 51.0;
  @override
  double get minExtent => 50.0;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
