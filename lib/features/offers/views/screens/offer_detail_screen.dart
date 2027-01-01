import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../../../core/ui/widgets/seo_wrapper.dart';
import '../../../parametres/themes/views/widgets/space_background.dart';
import '../../data/offer_models.dart';
import '../../providers/offers_provider.dart';

/// Fiche détaillée d'une offre : les 9 rubriques contractuelles & pédagogiques,
/// en 100 % « Sur devis ».
class OfferDetailScreen extends ConsumerWidget {
  const OfferDetailScreen({super.key, required this.serviceId});

  final String serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offersAsync = ref.watch(consultingOffersProvider);
    final info = ref.watch(responsiveInfoProvider);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final resolvedId = resolveOfferSlug(serviceId);

    return SpaceBackground(
      primaryColor: primary,
      secondaryColor: theme.colorScheme.secondary,
      starCount: 45,
      child: SafeArea(
        child: offersAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Erreur : $e')),
          data: (offers) {
            final offer = offers.where((o) => o.id == resolvedId).firstOrNull;
            if (offer == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.search_off, size: 52),
                    const SizedBox(height: 12),
                    const Text('Offre introuvable'),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => context.go('/offres'),
                      child: const Text('Retour aux offres'),
                    ),
                  ],
                ),
              );
            }

            final offersById = {for (final o in offers) o.id: o};

            return SeoWrapper(
              title: 'Offre ${offer.number} — ${offer.title} | Godzyken',
              description: offer.tagline,
              url: 'https://godzyken.github.io/portefolio/offres/${offer.id}',
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: info.isMobile ? 16 : 36,
                  vertical: info.isMobile ? 20 : 32,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1020),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextButton.icon(
                          onPressed: () => context.go('/offres'),
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text('Toutes les offres'),
                        ),
                        const SizedBox(height: 12),

                        // Hero de l'offre
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(info.isMobile ? 22 : 30),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface
                                .withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: primary.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                children: [
                                  _Pill(
                                    label: 'OFFRE ${offer.number}',
                                    color: primary,
                                  ),
                                  _Pill(
                                    label: offer.pricingLabel,
                                    color: theme.colorScheme.secondary,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              ResponsiveText.headlineSmall(
                                offer.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ResponsiveText.bodyLarge(
                                offer.tagline,
                                style: TextStyle(
                                  height: 1.55,
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Wrap(
                                spacing: 12,
                                runSpacing: 10,
                                children: [
                                  FilledButton.icon(
                                    onPressed: () => context.go(
                                      Uri(
                                        path: '/contact',
                                        queryParameters: {
                                          'type': offer.contactType,
                                        },
                                      ).toString(),
                                    ),
                                    icon: const Icon(Icons.mail_outline),
                                    label: const Text('Demander un devis'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: () => context.go('/diagnostic'),
                                    icon: const Icon(Icons.fact_check_outlined),
                                    label: const Text('Demander un diagnostic'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        if (offer.notice != null) ...[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: Colors.amber.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.info_outline,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ResponsiveText.bodyMedium(
                                    offer.notice!,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],

                        _DetailCard(
                          title: 'À qui s’adresse cette offre ?',
                          icon: Icons.groups_outlined,
                          child: ResponsiveText.bodyMedium(
                            offer.audience,
                            style: const TextStyle(height: 1.55),
                          ),
                        ),
                        const SizedBox(height: 16),

                        _BulletCard(
                          title: 'Problèmes résolus',
                          icon: Icons.report_problem_outlined,
                          items: offer.problemsSolved,
                        ),
                        const SizedBox(height: 16),

                        _BulletCard(
                          title: 'Objectifs',
                          icon: Icons.flag_outlined,
                          items: offer.objectives,
                        ),
                        const SizedBox(height: 16),

                        _BulletCard(
                          title: 'Interventions',
                          icon: Icons.build_outlined,
                          items: offer.interventions,
                          numbered: true,
                        ),
                        const SizedBox(height: 16),

                        if (offer.extraSectionTitle != null &&
                            offer.extraItems.isNotEmpty) ...[
                          _DetailCard(
                            title: offer.extraSectionTitle!,
                            icon: Icons.extension_outlined,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final item in offer.extraItems)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: primary.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: primary.withValues(alpha: 0.3),
                                      ),
                                    ),
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        _BulletCard(
                          title: 'Livrables',
                          icon: Icons.inventory_2_outlined,
                          items: offer.deliverables,
                        ),
                        const SizedBox(height: 16),

                        _BulletCard(
                          title: 'Responsabilités du client',
                          icon: Icons.handshake_outlined,
                          items: offer.clientResponsibilities,
                        ),
                        const SizedBox(height: 16),

                        _BulletCard(
                          title: 'Limites de la prestation',
                          icon: Icons.shield_outlined,
                          items: offer.limitations,
                        ),
                        const SizedBox(height: 16),

                        _DetailCard(
                          title: 'Étapes de réalisation',
                          icon: Icons.route_outlined,
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              for (var i = 0; i < offer.steps.length; i++) ...[
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme
                                        .colorScheme.surfaceContainerHighest
                                        .withValues(alpha: 0.45),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${i + 1}. ${offer.steps[i]}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                if (i < offer.steps.length - 1)
                                  const Icon(Icons.arrow_forward, size: 15),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        if (offer.followUps.isNotEmpty)
                          _DetailCard(
                            title: 'Possibilités de prolongement',
                            icon: Icons.trending_up_outlined,
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                for (final id in offer.followUps)
                                  if (offersById.containsKey(id))
                                    ActionChip(
                                      avatar: const Icon(
                                        Icons.arrow_forward,
                                        size: 16,
                                      ),
                                      label: Text(
                                        '${offersById[id]!.number} · ${offersById[id]!.title}',
                                      ),
                                      onPressed: () =>
                                          context.go('/offres/$id'),
                                    ),
                              ],
                            ),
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

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: primary),
              const SizedBox(width: 10),
              Expanded(
                child: ResponsiveText.titleMedium(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _BulletCard extends StatelessWidget {
  const _BulletCard({
    required this.title,
    required this.icon,
    required this.items,
    this.numbered = false,
  });

  final String title;
  final IconData icon;
  final List<String> items;
  final bool numbered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return _DetailCard(
      title: title,
      icon: icon,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    child: numbered
                        ? Text(
                            '${i + 1}.',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: primary,
                            ),
                          )
                        : Icon(
                            Icons.check_circle_outline,
                            size: 16,
                            color: primary,
                          ),
                  ),
                  Expanded(
                    child: ResponsiveText.bodyMedium(
                      items[i],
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
