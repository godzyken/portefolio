import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../offers/providers/offers_provider.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/expertise_models.dart';
import '../../providers/expertises_provider.dart';

class ExpertisesScreen extends ConsumerWidget {
  const ExpertisesScreen({super.key});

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
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final expertisesAsync = ref.watch(expertisesProvider);
    final offersMap = <String, String>{
      for (final o in ref.watch(consultingOffersProvider).asData?.value ?? [])
        o.id: o.title,
    };

    return SeoWrapper(
      title: 'Expertises | Godzyken — AMOA, Architecture, Flutter & IA',
      description:
          'Six expertises reliées en une chaîne de valeur unique : du besoin métier à la solution opérationnelle.',
      url: 'https://godzyken.github.io/portefolio/expertises',
      child: SpaceBackground(
        primaryColor: theme.colorScheme.primary,
        secondaryColor: theme.colorScheme.secondary,
        starCount: 55,
        child: SafeArea(
          child: expertisesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Erreur : $e')),
            data: (expertises) => SingleChildScrollView(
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
                      _buildHeader(context, theme, expertises),
                      const SizedBox(height: 36),
                      for (final item in expertises) ...[
                        _ExpertiseCard(
                          expertise: item,
                          icon: _iconFor(item.icon),
                          offerTitles: offersMap,
                        ),
                        const SizedBox(height: 20),
                      ],
                      const SizedBox(height: 16),
                      _buildBottomCta(context, theme, info.isMobile),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ThemeData theme,
    List<ExpertiseDetail> expertises,
  ) {
    final primary = theme.colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: primary.withValues(alpha: 0.4)),
          ),
          child: Text(
            'CHAÎNE DE VALEUR INTÉGRÉE',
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
          'Six expertises complémentaires, pas six métiers isolés.',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ResponsiveText.bodyLarge(
            'Chaque intervention s’inscrit dans une continuité : comprendre le métier, structurer l’architecture, construire avec rigueur, intégrer l’IA avec discernement et sécuriser le déploiement.',
            style: TextStyle(
              height: 1.6,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (var i = 0; i < expertises.length; i++) ...[
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: theme.colorScheme.outline.withValues(alpha: 0.28),
                  ),
                ),
                child: Text(
                  '0${expertises[i].order} · ${expertises[i].title}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (i < expertises.length - 1)
                Icon(
                  Icons.arrow_forward,
                  size: 14,
                  color: primary.withValues(alpha: 0.7),
                ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildBottomCta(
    BuildContext context,
    ThemeData theme,
    bool isMobile,
  ) {
    final primary = theme.colorScheme.primary;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 22 : 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            primary.withValues(alpha: 0.16),
            theme.colorScheme.surface.withValues(alpha: 0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primary.withValues(alpha: 0.35)),
      ),
      child: Wrap(
        spacing: 20,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveText.titleLarge(
                  'Besoin de cadrer votre priorité ?',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                ResponsiveText.bodyMedium(
                  'Consultez les 7 offres détaillées (sur devis) ou présentez directement votre contexte.',
                  style: TextStyle(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
                  ),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                onPressed: () => context.go('/offres'),
                icon: const Icon(Icons.layers_outlined),
                label: const Text('Voir les 7 offres'),
              ),
              OutlinedButton.icon(
                onPressed: () => context.go('/contact'),
                icon: const Icon(Icons.mail_outline),
                label: const Text('Présenter mon projet'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExpertiseCard extends StatelessWidget {
  const _ExpertiseCard({
    required this.expertise,
    required this.icon,
    required this.offerTitles,
  });

  final ExpertiseDetail expertise;
  final IconData icon;
  final Map<String, String> offerTitles;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final secondary = theme.colorScheme.secondary;

    return Container(
      padding: const EdgeInsets.all(24),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: primary, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MAILLON 0${expertise.order}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: primary,
                      ),
                    ),
                    ResponsiveText.titleLarge(
                      expertise.title,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    ResponsiveText.bodySmall(
                      expertise.tagline,
                      style: TextStyle(
                        color: secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 780;
              final left = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label('Enjeu métier'),
                  const SizedBox(height: 4),
                  ResponsiveText.bodyMedium(
                    expertise.businessChallenge,
                    style: TextStyle(
                      height: 1.55,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.84),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _Label('Apport concret'),
                  const SizedBox(height: 4),
                  ResponsiveText.bodyMedium(
                    expertise.concreteValue,
                    style: TextStyle(
                      height: 1.55,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.88),
                    ),
                  ),
                ],
              );
              final right = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label('Livrables types'),
                  const SizedBox(height: 6),
                  for (final d in expertise.deliverables)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 16,
                            color: primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: ResponsiveText.bodySmall(d)),
                        ],
                      ),
                    ),
                  const SizedBox(height: 10),
                  const _Label('Ancrage projet'),
                  const SizedBox(height: 4),
                  ResponsiveText.bodySmall(
                    expertise.linkedProjectNote,
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      height: 1.45,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.72),
                    ),
                  ),
                ],
              );

              if (!isWide) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [left, const SizedBox(height: 18), right],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: left),
                  const SizedBox(width: 28),
                  Expanded(flex: 5, child: right),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            color: theme.colorScheme.outline.withValues(alpha: 0.16),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'Offres liées :',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              for (final id in expertise.linkedOfferIds)
                ActionChip(
                  avatar: const Icon(Icons.layers_outlined, size: 16),
                  label: Text(offerTitles[id] ?? id),
                  onPressed: () => context.go('/offres/$id'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.9),
      ),
    );
  }
}
