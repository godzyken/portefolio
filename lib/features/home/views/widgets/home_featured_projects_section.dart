import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/ui/widgets/responsive_text.dart';
import '../../data/positioning_models.dart';

class HomeFeaturedProjectsSection extends StatelessWidget {
  const HomeFeaturedProjectsSection({super.key, required this.projects});

  final List<FeaturedCaseStudy> projects;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResponsiveText.headlineSmall(
          'Réalisations & études de cas',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        ResponsiveText.bodyMedium(
          'Présentation factuelle de projets en développement et d’une étude de cas anonymisée — sans indicateurs commerciaux non vérifiés.',
          style: TextStyle(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
          ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final cols = width >= 1060
                ? 3
                : width >= 720
                    ? 2
                    : 1;
            const spacing = 18.0;
            final cardWidth = (width - spacing * (cols - 1)) / cols;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final project in projects)
                  SizedBox(
                    width: cardWidth,
                    child: _FeaturedProjectCard(project: project),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () => context.go('/realisations'),
            icon: const Icon(Icons.work_outline, size: 18),
            label: const Text('Explorer toutes les réalisations'),
          ),
        ),
      ],
    );
  }
}

class _FeaturedProjectCard extends StatelessWidget {
  const _FeaturedProjectCard({required this.project});

  final FeaturedCaseStudy project;

  Color _statusColor(ThemeData theme) => switch (project.statusType) {
        CaseStudyStatus.operational => Colors.green,
        CaseStudyStatus.inDevelopment => Colors.amber,
        CaseStudyStatus.prototype => theme.colorScheme.secondary,
        CaseStudyStatus.caseStudyAnonymized => theme.colorScheme.primary,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final badgeColor = _statusColor(theme);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => context.go('/realisations/${project.id}'),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.22),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Badge de statut honnête
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: badgeColor.withValues(alpha: 0.45)),
              ),
              child: Text(
                project.statusLabel,
                style: TextStyle(
                  color: badgeColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ResponsiveText.titleLarge(
              project.title,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            ResponsiveText.bodySmall(
              project.sector,
              style: TextStyle(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            _InfoBlock(label: 'Contexte', text: project.context),
            _InfoBlock(label: 'Besoin métier', text: project.businessNeed),
            _InfoBlock(label: 'Travail réalisé', text: project.workDone),
            _InfoBlock(label: 'État réel', text: project.currentState),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tech in project.techChoices)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tech,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Flexible(
                  child: Text(
                    'Lire la fiche complète',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.label, required this.text});

  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.bodySmall?.copyWith(
            height: 1.48,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
          ),
          children: [
            TextSpan(
              text: '$label : ',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurface,
              ),
            ),
            TextSpan(text: text),
          ],
        ),
      ),
    );
  }
}
