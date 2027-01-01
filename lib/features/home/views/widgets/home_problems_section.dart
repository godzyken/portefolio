import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/responsive_text.dart';
import '../../data/positioning_models.dart';

class HomeProblemsSection extends StatelessWidget {
  const HomeProblemsSection({
    super.key,
    required this.problems,
    required this.isMobile,
  });

  final List<ClientProblem> problems;
  final bool isMobile;

  IconData _iconFor(String key) => switch (key) {
        'lightbulb' => Icons.lightbulb_outline,
        'hub' => Icons.hub_outlined,
        'repeat' => Icons.repeat_outlined,
        'apps' => Icons.apps_outlined,
        'smart_toy' => Icons.smart_toy_outlined,
        'track_changes' => Icons.track_changes_outlined,
        'handshake' => Icons.handshake_outlined,
        _ => Icons.check_circle_outline,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResponsiveText.headlineSmall(
          'Les problématiques auxquelles je réponds',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        ResponsiveText.bodyMedium(
          'Des situations concrètes rencontrées par les dirigeants, PME, associations et équipes projet.',
          style: TextStyle(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
          ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final cols = width >= 1000
                ? 3
                : width >= 640
                    ? 2
                    : 1;
            const spacing = 16.0;
            final cardWidth = (width - spacing * (cols - 1)) / cols;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final problem in problems)
                  SizedBox(
                    width: cardWidth,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color:
                              theme.colorScheme.outline.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: primary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              _iconFor(problem.icon),
                              color: primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ResponsiveText.titleSmall(
                                  problem.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ResponsiveText.bodyMedium(
                                  problem.description,
                                  style: TextStyle(
                                    height: 1.5,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
