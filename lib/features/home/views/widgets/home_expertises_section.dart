import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/widgets/responsive_text.dart';
import '../../data/positioning_models.dart';

class HomeExpertisesSection extends StatelessWidget {
  const HomeExpertisesSection({super.key, required this.expertises});

  final List<ExpertiseSummary> expertises;

  IconData _iconFor(String key) => switch (key) {
        'assignment' => Icons.assignment_outlined,
        'architecture' => Icons.architecture_outlined,
        'devices' => Icons.devices_outlined,
        'auto_awesome' => Icons.auto_awesome_outlined,
        'timeline' => Icons.timeline_outlined,
        'sync_alt' => Icons.sync_alt_outlined,
        _ => Icons.layers_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ResponsiveText.headlineSmall(
                    'Six expertises, une seule chaîne de valeur',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  ResponsiveText.bodyMedium(
                    'Chaque compétence renforce la suivante pour éviter les ruptures entre vision métier, architecture et mise en œuvre.',
                    style: TextStyle(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.78),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
                for (var i = 0; i < expertises.length; i++)
                  SizedBox(
                    width: cardWidth,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => context.go('/expertises'),
                      child: Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color:
                              theme.colorScheme.surface.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: primary.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: primary.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    _iconFor(expertises[i].icon),
                                    color: primary,
                                    size: 22,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '0${i + 1}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                    color: primary.withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ResponsiveText.titleMedium(
                              expertises[i].title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ResponsiveText.bodyMedium(
                              expertises[i].summary,
                              style: TextStyle(
                                height: 1.55,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => context.go('/offres'),
            icon: const Icon(Icons.layers_outlined, size: 18),
            label: const Text('Découvrir les 7 offres (sur devis)'),
          ),
        ),
      ],
    );
  }
}
