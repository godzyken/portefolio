import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/offer_models.dart';
import '../../providers/offers_provider.dart';

/// Catalogue commercial des 7 offres Godzyken — 100 % « Sur devis ».
class OffersCatalogScreen extends ConsumerWidget {
  const OffersCatalogScreen({
    super.key,
    this.highlightCategory,
    this.highlightServiceId,
  });

  final String? highlightCategory;
  final String? highlightServiceId;

  IconData _iconFor(String key) => switch (key) {
        'fact_check' => Icons.fact_check_outlined,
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
    final offersAsync = ref.watch(consultingOffersProvider);
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final highlightedId = highlightServiceId != null
        ? resolveOfferSlug(highlightServiceId!)
        : (highlightCategory != null
            ? resolveOfferSlug(highlightCategory!)
            : null);

    return SeoWrapper(
      title: 'Offres & Prestations (Sur devis) | Godzyken',
      description:
          'Sept offres structurées du diagnostic stratégique à la transformation digitale, présentées en toute transparence sur devis.',
      url: 'https://godzyken.github.io/portefolio/offres',
      child: SpaceBackground(
        primaryColor: primary,
        secondaryColor: theme.colorScheme.secondary,
        starCount: 55,
        child: SafeArea(
          child: offersAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Erreur : $e')),
            data: (offers) => SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: info.isMobile ? 16 : 36,
                vertical: info.isMobile ? 20 : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // En-tête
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
                          'PRESTATIONS 100 % SUR DEVIS',
                          style: TextStyle(
                            color: primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      ResponsiveText.headlineMedium(
                        'Sept offres compréhensibles, cadrées et sans jargon inutile.',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 10),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 820),
                        child: ResponsiveText.bodyLarge(
                          'Chaque prestation précise à qui elle s’adresse, quel problème elle résout, les livrables attendus, les responsabilités du client et ses limites. Aucun tarif générique affiché : chaque devis est établi après compréhension de votre besoin réel.',
                          style: TextStyle(
                            height: 1.6,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.82),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          FilledButton.icon(
                            onPressed: () => context.go('/diagnostic'),
                            icon: const Icon(Icons.fact_check_outlined),
                            label: const Text('Demander un diagnostic'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => context.go('/contact'),
                            icon: const Icon(Icons.mail_outline),
                            label: const Text('Présenter mon projet'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Grille des 7 offres
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final width = constraints.maxWidth;
                          final cols = width >= 1040
                              ? 3
                              : width >= 680
                                  ? 2
                                  : 1;
                          const spacing = 18.0;
                          final cardWidth =
                              (width - spacing * (cols - 1)) / cols;

                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              for (final offer in offers)
                                SizedBox(
                                  width: cardWidth,
                                  child: _OfferSummaryCard(
                                    offer: offer,
                                    icon: _iconFor(offer.icon),
                                    highlighted: offer.id == highlightedId,
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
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
}

class _OfferSummaryCard extends StatelessWidget {
  const _OfferSummaryCard({
    required this.offer,
    required this.icon,
    required this.highlighted,
  });

  final ConsultingOffer offer;
  final IconData icon;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => context.go('/offres/${offer.id}'),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: highlighted
                ? primary
                : theme.colorScheme.outline.withValues(alpha: 0.24),
            width: highlighted ? 1.8 : 1,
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
                  child: Icon(icon, color: primary, size: 22),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    offer.pricingLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'OFFRE ${offer.number}',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: primary.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 4),
            ResponsiveText.titleMedium(
              offer.title,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            ResponsiveText.bodySmall(
              offer.tagline,
              style: TextStyle(
                height: 1.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Public : ${offer.audience}',
              style: theme.textTheme.bodySmall?.copyWith(
                height: 1.4,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.68),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Livrables clés :',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            for (final d in offer.deliverables.take(3))
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check, size: 14, color: primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        d,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  'Voir le détail complet',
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
