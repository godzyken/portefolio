import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/case_study_models.dart';
import '../../providers/case_studies_provider.dart';

/// Page Réalisations structurée par statut réel (aucun KPI simulé,
/// EMAP-82 anonymisé, Egote Live & Compta4me exclus).
class RealisationsScreen extends ConsumerWidget {
  const RealisationsScreen({super.key});

  Color _colorFor(CaseStudyCategory category, ThemeData theme) =>
      switch (category) {
        CaseStudyCategory.operational => Colors.green,
        CaseStudyCategory.inDevelopment => Colors.amber,
        CaseStudyCategory.prototype => theme.colorScheme.secondary,
        CaseStudyCategory.caseStudyAnonymized => theme.colorScheme.primary,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(caseStudiesProvider);
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return SeoWrapper(
      title: 'Réalisations & Études de cas | Godzyken',
      description:
          'Découvrez les projets en développement, prototypes et études de cas anonymisées de Godzyken — sans indicateurs non vérifiés.',
      url: 'https://godzyken.github.io/portefolio/realisations',
      child: SpaceBackground(
        primaryColor: primary,
        secondaryColor: theme.colorScheme.secondary,
        starCount: 55,
        child: SafeArea(
          child: dataAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Erreur : $e')),
            data: (studies) {
              const orderedCategories = [
                CaseStudyCategory.operational,
                CaseStudyCategory.inDevelopment,
                CaseStudyCategory.prototype,
                CaseStudyCategory.caseStudyAnonymized,
              ];

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: info.isMobile ? 16 : 36,
                  vertical: info.isMobile ? 20 : 36,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1180),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: primary.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Text(
                            'TRANSPARENCE & PREUVES RÉELLES',
                            style: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        ResponsiveText.headlineMedium(
                          'Réalisations et études de cas',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 820),
                          child: ResponsiveText.bodyLarge(
                            'Chaque fiche présente un problème métier, une analyse AMOA, les choix d’architecture et l’état d’avancement réel du projet. Les prototypes et travaux en développement ne sont jamais présentés comme des produits commercialisés.',
                            style: TextStyle(
                              height: 1.6,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.82),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        for (final cat in orderedCategories) ...[
                          _CategorySection(
                            category: cat,
                            color: _colorFor(cat, theme),
                            items: studies
                                .where((s) => s.statusType == cat)
                                .toList(),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.category,
    required this.color,
    required this.items,
  });

  final CaseStudyCategory category;
  final Color color;
  final List<CaseStudy> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ResponsiveText.titleLarge(
                category.sectionTitle,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (items.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.2),
              ),
            ),
            child: ResponsiveText.bodyMedium(
              'Aucun projet commercial tiers n’est publié dans cette section tant que son exploitation et l’autorisation de communication ne sont pas formellement validées.',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final cols = width >= 980 ? 2 : 1;
              const spacing = 18.0;
              final cardWidth = (width - spacing * (cols - 1)) / cols;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final item in items)
                    SizedBox(
                      width: cardWidth,
                      child: _CaseStudyCard(study: item, badgeColor: color),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}

class _CaseStudyCard extends StatelessWidget {
  const _CaseStudyCard({
    required this.study,
    required this.badgeColor,
  });

  final CaseStudy study;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => context.go('/realisations/${study.id}'),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: badgeColor.withValues(alpha: 0.45)),
              ),
              child: Text(
                study.statusLabel,
                style: TextStyle(
                  color: badgeColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ResponsiveText.titleLarge(
              study.title,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            ResponsiveText.bodySmall(
              study.sector,
              style: TextStyle(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ResponsiveText.bodyMedium(
              study.initialProblem,
              style: TextStyle(
                height: 1.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tech in study.technologies.take(5))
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
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'Lire la fiche complète (13 rubriques)',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.arrow_forward, size: 16, color: primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
