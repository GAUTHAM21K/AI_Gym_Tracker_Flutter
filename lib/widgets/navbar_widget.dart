import 'package:flutter/material.dart';

class NavbarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<IconData> items;

  const NavbarWidget({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const double navBarHeight = 66.0;
    const double circleSize = 46.0;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        24,
        0,
        24,
        34,
      ), // Clean floating position
      child: Container(
        height: navBarHeight,
        decoration: BoxDecoration(
          // Use 94% opacity as requested so it's not fully transparent
          color: colorScheme.surfaceContainer.withOpacity(0.80),
          borderRadius: BorderRadius.circular(navBarHeight),
          border: Border.all(
            // 0.2 opacity makes the neon border look like a subtle glow
            color: colorScheme.primary.withOpacity(0.2),
            width: 1.2,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            double sectionWidth = constraints.maxWidth / items.length;
            double circleOffset =
                (sectionWidth * currentIndex) +
                (sectionWidth / 2) -
                (circleSize / 2);

            return Stack(
              children: [
                // Sliding Active Indicator (Themed)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  left: circleOffset,
                  top: (navBarHeight - circleSize) / 2,
                  child: Container(
                    width: circleSize,
                    height: circleSize,
                    decoration: BoxDecoration(
                      color: colorScheme.primary, // Neon accent from theme
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                // Icon Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(items.length, (index) {
                    final bool isSelected = currentIndex == index;
                    return GestureDetector(
                      onTap: () => onTap(index),
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: sectionWidth,
                        height: navBarHeight,
                        child: AnimatedScale(
                          // If selected, it grows to 1.25x (or your preferred scale)
                          scale: isSelected ? 1.5 : 1.0,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves
                              .easeOutBack, // Gives it a slight "pop" effect
                          child: Icon(
                            items[index],
                            // size remains 24, but the 'scale' makes it look bigger
                            size: 24,
                            color: isSelected
                                ? Colors.black
                                : colorScheme.onSurface.withOpacity(0.4),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
