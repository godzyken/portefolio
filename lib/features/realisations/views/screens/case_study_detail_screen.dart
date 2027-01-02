import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/case_study_models.dart';
import '../../providers/case_studies_provider.dart';

/// Fiche projet complète (13 rubriques métier & technique).
class CaseStudyDetailScreen extends ConsumerWidget {
  const CaseStudyDetailScreen({super.key, required this.studyId});

  final String studyId;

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

    return SpaceBackground(
      primaryColor: primary,
      secondaryColor: theme.colorScheme.secondary,
      starCount: 45,
      child: SafeArea(
        child: dataAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (studies) {
            final study = studies.where((s) => s.id == studyId).firstOrNull;
            if (study == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.search_off, size: 52),
                    const SizedBox(height: 12),
                    const Text('Réalisation introuvable'),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => context.go('/realisations'),
                      child: const Text('Retour aux réalisations'),
                    ),
                  ],
                ),
              );
            }

            final badgeColor = _colorFor(study.statusType, theme);

            return SeoWrapper(
              title: '${study.title} | Réalisations Godzyken',
              description: study.context,
              url:
                  'https://godzyken.github.io/portefolio/realisations/${study.id}',
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: info.isMobile ? 16 : 36,
                  vertical: info.isMobile ? 20 : 32,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextButton.icon(
                          onPressed: () => context.go('/realisations'),
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text('Toutes les réalisations'),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(info.isMobile ? 22 : 30),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface
                                .withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: badgeColor.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: badgeColor.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: badgeColor.withValues(alpha: 0.45),
                                  ),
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
                              ResponsiveText.headlineSmall(
                                study.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              ResponsiveText.bodyMedium(
                                'Secteur d’activité : ${study.sector}',
                                style: TextStyle(
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.72),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        _TextSection(
                          number: '01',
                          title: 'Contexte',
                          text: study.context,
                        ),
                        _TextSection(
                          number: '02',
                          title: 'Problème initial',
                          text: study.initialProblem,
                        ),
                        _ListSection(
                          number: '03',
                          title: 'Objectifs',
                          items: study.objectives,
                        ),
                        _TextSection(
                          number: '04',
                          title: 'Analyse AMOA',
                          text: study.amoaAnalysis,
                        ),
                        _TextSection(
                          number: '05',
                          title: 'Architecture proposée',
                          text: study.proposedArchitecture,
                        ),
                        _ChipSection(
                          number: '06',
                          title: 'Technologies utilisées',
                          items: study.technologies,
                        ),
                        _ListSection(
                          number: '07',
                          title: 'Fonctionnalités développées',
                          items: study.features,
                        ),
                        _TextSection(
                          number: '08',
                          title: 'Difficultés rencontrées',
                          text: study.difficulties,
                        ),
                        _TextSection(
                          number: '09',
                          title: 'État d’avancement réel',
                          text: study.progressStatus,
                        ),
                        _TextSection(
                          number: '10',
                          title: 'Enseignements',
                          text: study.lessons,
                        ),
                        _TextSection(
                          number: '11',
                          title: 'Perspectives',
                          text: study.perspectives,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            FilledButton.icon(
                              onPressed: () => context.go('/contact'),
                              icon: const Icon(Icons.mail_outline),
                              label: const Text(
                                'Discuter d’un besoin similaire',
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => context.go('/offres'),
                              icon: const Icon(Icons.layers_outlined),
                              label: const Text('Voir les 7 offres'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TextSection extends StatelessWidget {
  const _TextSection({
    required this.number,
    required this.title,
    required this.text,
  });

  final String number;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number · $title'.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: primary,
            ),
          ),
          const SizedBox(height: 8),
          ResponsiveText.bodyMedium(text, style: const TextStyle(height: 1.55)),
        ],
      ),
    );
  }
}

class _ListSection extends StatelessWidget {
  const _ListSection({
    required this.number,
    required this.title,
    required this.items,
  });

  final String number;
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number · $title'.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: primary,
            ),
          ),
          const SizedBox(height: 10),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_circle_outline, size: 16, color: primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ResponsiveText.bodyMedium(
                      item,
                      style: const TextStyle(height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ChipSection extends StatelessWidget {
  const _ChipSection({
    required this.number,
    required this.title,
    required this.items,
  });

  final String number;
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$number · $title'.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: primary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in items)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
